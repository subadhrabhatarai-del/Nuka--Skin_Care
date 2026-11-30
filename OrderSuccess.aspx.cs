using System;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Linq;
using System.Web;
using System.Web.UI;

namespace Nuka__Skincare
{
    public partial class OrderSuccess : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Auth.RequireLogin(this);
            if (!Auth.IsLoggedIn || !Auth.CurrentUserId.HasValue) return;

            int orderId;
            if (!Int32.TryParse(Request.QueryString["id"], out orderId))
            {
                RedirectHome();
                return;
            }

            DataTable orders = Db.Query(
                "SELECT OrderId,Total FROM dbo.Orders WHERE OrderId=@OrderId AND UserId=@UserId",
                new SqlParameter("@OrderId", SqlDbType.Int) { Value = orderId },
                new SqlParameter("@UserId", SqlDbType.Int) { Value = Auth.CurrentUserId.Value });
            if (orders.Rows.Count != 1)
            {
                RedirectHome();
                return;
            }

            DataTable itemRows = Db.Query(
                "SELECT ProductName,Quantity,UnitPrice*Quantity AS LineTotal FROM dbo.OrderItems " +
                "WHERE OrderId=@OrderId ORDER BY OrderItemId",
                new SqlParameter("@OrderId", SqlDbType.Int) { Value = orderId });
            litOrderHeading.Text = "Thank you, order #" + orderId + " placed";
            litOrderTotal.Text = Convert.ToDecimal(orders.Rows[0]["Total"]).ToString("0.00", CultureInfo.InvariantCulture);
            rptOrderItems.DataSource = itemRows.AsEnumerable().Select(row => new
            {
                ProductName = row.Field<string>("ProductName"),
                Quantity = row.Field<int>("Quantity"),
                LineTotal = row.Field<decimal>("LineTotal")
            }).ToList();
            rptOrderItems.DataBind();
        }

        private void RedirectHome()
        {
            Response.Redirect("Default.aspx", false);
            HttpContext.Current.ApplicationInstance.CompleteRequest();
        }
    }
}
