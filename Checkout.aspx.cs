using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;

namespace Nuka__Skincare
{
    public partial class Checkout : Page
    {
        private const string CartSessionKey = "NukaCart";

        private sealed class CheckoutItem
        {
            public int ProductId { get; set; }
            public string ProductName { get; set; }
            public int Quantity { get; set; }
            public decimal UnitPrice { get; set; }
            public decimal LineTotal { get { return UnitPrice * Quantity; } }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            Auth.RequireLogin(this);
            if (!Auth.IsLoggedIn) return;

            if (!IsPostBack)
                txtFullName.Text = Convert.ToString(Session["UserName"]);

            BindSummary();
        }

        private void BindSummary()
        {
            List<CartLine> cart = Session[CartSessionKey] as List<CartLine>;
            if (cart == null || !cart.Any(line => line != null && line.Quantity > 0))
            {
                RedirectToCart();
                return;
            }

            DataTable products = Db.GetProducts();
            int removed = cart.RemoveAll(line => line == null || line.Quantity <= 0 ||
                !products.AsEnumerable().Any(product => product.Field<int>("ProductId") == line.ProductId));
            int? currentUserId = Auth.CurrentUserId;
            if (removed > 0 && currentUserId.HasValue)
                CartStore.Save(Session, currentUserId.Value);

            if (cart.Count == 0)
            {
                RedirectToCart();
                return;
            }

            List<CheckoutItem> items = CreateItems(cart, products);
            rptCheckout.DataSource = items;
            rptCheckout.DataBind();
            litCheckoutTotal.Text = items.Sum(item => item.LineTotal).ToString("0.00");
        }

        protected void btnPlace_Click(object sender, EventArgs e)
        {
            if (!Auth.IsLoggedIn || !Auth.CurrentUserId.HasValue || !Page.IsValid) return;

            string fullName = txtFullName.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string address = txtAddress.Text.Trim();
            string city = txtCity.Text.Trim();
            string pincode = txtPincode.Text.Trim();
            if (String.IsNullOrWhiteSpace(fullName) || String.IsNullOrWhiteSpace(phone) ||
                String.IsNullOrWhiteSpace(address) || String.IsNullOrWhiteSpace(city) ||
                String.IsNullOrWhiteSpace(pincode) || fullName.Length > 100 || phone.Length > 20 || address.Length > 300 ||
                city.Length > 80 || pincode.Length > 10 ||
                !Regex.IsMatch(phone, @"\A[6-9]\d{9}\z") || !Regex.IsMatch(pincode, @"\A\d{6}\z"))
            {
                ShowError("Please check the delivery details and try again.");
                return;
            }

            List<CartLine> cart = Session[CartSessionKey] as List<CartLine>;
            if (cart == null || cart.Count == 0)
            {
                ShowError("Your bag is empty.");
                return;
            }

            int userId = Auth.CurrentUserId.Value;
            int orderId;
            try
            {
                DataTable products = Db.GetProducts();
                List<CheckoutItem> items = CreateItems(cart, products);
                if (items.Count == 0 || items.Count != cart.Count)
                {
                    ShowError("One or more items are no longer available. Please review your bag.");
                    return;
                }

                decimal total = items.Sum(item => item.LineTotal);
                using (SqlConnection connection = Db.OpenConnection())
                using (SqlTransaction transaction = connection.BeginTransaction())
                {
                    try
                    {
                        using (var command = new SqlCommand(
                            "INSERT INTO dbo.Orders (UserId,Status,Total,FullName,Phone,Address,City,Pincode,PaymentMethod) " +
                            "VALUES (@UserId,N'Pending',@Total,@FullName,@Phone,@Address,@City,@Pincode,N'COD'); " +
                            "SELECT CAST(SCOPE_IDENTITY() AS INT);", connection, transaction))
                        {
                            command.Parameters.Add("@UserId", SqlDbType.Int).Value = userId;
                            command.Parameters.Add("@Total", SqlDbType.Decimal).Value = total;
                            command.Parameters["@Total"].Precision = 10;
                            command.Parameters["@Total"].Scale = 2;
                            command.Parameters.Add("@FullName", SqlDbType.NVarChar, 100).Value = fullName;
                            command.Parameters.Add("@Phone", SqlDbType.NVarChar, 20).Value = phone;
                            command.Parameters.Add("@Address", SqlDbType.NVarChar, 300).Value = address;
                            command.Parameters.Add("@City", SqlDbType.NVarChar, 80).Value = city;
                            command.Parameters.Add("@Pincode", SqlDbType.NVarChar, 10).Value = pincode;
                            orderId = Convert.ToInt32(command.ExecuteScalar());
                        }

                        using (var command = new SqlCommand(
                            "INSERT INTO dbo.OrderItems (OrderId,ProductId,ProductName,UnitPrice,Quantity) " +
                            "VALUES (@OrderId,@ProductId,@ProductName,@UnitPrice,@Quantity)",
                            connection, transaction))
                        {
                            command.Parameters.Add("@OrderId", SqlDbType.Int).Value = orderId;
                            command.Parameters.Add("@ProductId", SqlDbType.Int);
                            command.Parameters.Add("@ProductName", SqlDbType.NVarChar, 150);
                            command.Parameters.Add("@UnitPrice", SqlDbType.Decimal).Precision = 10;
                            command.Parameters["@UnitPrice"].Scale = 2;
                            command.Parameters.Add("@Quantity", SqlDbType.Int);
                            foreach (CheckoutItem item in items)
                            {
                                command.Parameters["@ProductId"].Value = item.ProductId;
                                command.Parameters["@ProductName"].Value = item.ProductName;
                                command.Parameters["@UnitPrice"].Value = item.UnitPrice;
                                command.Parameters["@Quantity"].Value = item.Quantity;
                                command.ExecuteNonQuery();
                            }
                        }

                        transaction.Commit();
                    }
                    catch
                    {
                        try { transaction.Rollback(); } catch { }
                        throw;
                    }
                }
            }
            catch (Exception)
            {
                ShowError("We could not place your order. Please try again.");
                return;
            }

            try
            {
                CartStore.Clear(Session, userId);
            }
            catch (Exception)
            {
                ShowError("Your order was placed, but we could not clear your saved bag.");
                return;
            }

            Response.Redirect("OrderSuccess.aspx?id=" + orderId, false);
            HttpContext.Current.ApplicationInstance.CompleteRequest();
        }

        private static List<CheckoutItem> CreateItems(List<CartLine> cart, DataTable products)
        {
            var items = new List<CheckoutItem>();
            foreach (CartLine line in cart)
            {
                if (line == null || line.Quantity <= 0) continue;
                DataRow product = products.AsEnumerable().FirstOrDefault(row =>
                    row.Field<int>("ProductId") == line.ProductId);
                if (product == null) continue;
                items.Add(new CheckoutItem
                {
                    ProductId = line.ProductId,
                    ProductName = product.Field<string>("Name"),
                    UnitPrice = product.Field<decimal>("Price"),
                    Quantity = line.Quantity
                });
            }
            return items;
        }

        private void RedirectToCart()
        {
            Response.Redirect("Cart.aspx", false);
            HttpContext.Current.ApplicationInstance.CompleteRequest();
        }

        private void ShowError(string message)
        {
            lblMsg.CssClass = "msg-err";
            lblMsg.Text = HttpUtility.HtmlEncode(message);
        }
    }
}
