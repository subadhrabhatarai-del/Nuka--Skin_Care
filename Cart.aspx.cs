using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web.UI.WebControls;

namespace Nuka__Skincare
{
    public partial class Cart : System.Web.UI.Page
    {
        private const string CartSessionKey = "NukaCart";

        private List<CartLine> Lines
        {
            get
            {
                var lines = Session[CartSessionKey] as List<CartLine>;
                if (lines == null) Session[CartSessionKey] = lines = new List<CartLine>();
                return lines;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            BindCart();
        }

        protected void rptCart_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int productId;
            if (!Int32.TryParse(Convert.ToString(e.CommandArgument), out productId)) return;
            CartLine line = Lines.FirstOrDefault(x => x.ProductId == productId);
            if (line == null) return;

            if (e.CommandName == "Increase") line.Quantity++;
            else if (e.CommandName == "Decrease") line.Quantity--;
            else if (e.CommandName == "Remove") line.Quantity = 0;
            Lines.RemoveAll(x => x.Quantity < 1);
            SaveForCurrentUser();
            BindCart();
        }

        public static void AddProduct(System.Web.SessionState.HttpSessionState session, int productId)
        {
            var lines = session[CartSessionKey] as List<CartLine>;
            if (lines == null) session[CartSessionKey] = lines = new List<CartLine>();
            CartLine line = lines.FirstOrDefault(x => x.ProductId == productId);
            if (line == null) lines.Add(new CartLine { ProductId = productId, Quantity = 1 });
            else line.Quantity++;

            int? userId = Auth.CurrentUserId;
            if (Auth.IsLoggedIn && userId.HasValue) CartStore.Save(session, userId.Value);
        }

        private void BindCart()
        {
            DataTable products = Db.GetProducts();
            var cartProducts = from line in Lines
                               join product in products.AsEnumerable()
                               on line.ProductId equals product.Field<int>("ProductId")
                               select new
                               {
                                   ProductId = line.ProductId,
                                   Quantity = line.Quantity,
                                   Name = product.Field<string>("Name"),
                                   Category = product.Field<string>("Category"),
                                   Image = product.Field<string>("Image"),
                                   Price = product.Field<decimal>("Price")
                               };
            var items = cartProducts.ToList();
            int removed = Lines.RemoveAll(line => !products.AsEnumerable().Any(product => product.Field<int>("ProductId") == line.ProductId));
            if (removed > 0) SaveForCurrentUser();
            pnlEmpty.Visible = items.Count == 0;
            pnlCart.Visible = items.Count > 0;
            rptCart.DataSource = items;
            rptCart.DataBind();
            string cartTotal = items.Sum(item => item.Price * item.Quantity).ToString("0.00");
            lblSubtotal.Text = cartTotal;
            lblTotal.Text = cartTotal;
        }

        private void SaveForCurrentUser()
        {
            int? userId = Auth.CurrentUserId;
            if (Auth.IsLoggedIn && userId.HasValue) CartStore.Save(Session, userId.Value);
        }
    }
}
