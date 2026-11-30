using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Nuka__Skincare
{
    public partial class MyOrders : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Auth.RequireLogin(this);
            if (!IsPostBack && Auth.CurrentUserId.HasValue)
            {
                DataTable orders = Db.Query("SELECT OrderId,OrderDate,Status,Total FROM Orders WHERE UserId=@u ORDER BY OrderDate DESC",
                    new SqlParameter("@u", Auth.CurrentUserId.Value));
                pnlEmpty.Visible = orders.Rows.Count == 0;
                rptOrders.DataSource = orders;
                rptOrders.DataBind();
            }
        }

        protected void rptOrders_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType != ListItemType.Item && e.Item.ItemType != ListItemType.AlternatingItem) return;
            int orderId = Convert.ToInt32(DataBinder.Eval(e.Item.DataItem, "OrderId"));
            Repeater itemsRepeater = (Repeater)e.Item.FindControl("rptItems");
            DataTable items = Db.Query("SELECT ProductName,Quantity,UnitPrice * Quantity AS LineTotal FROM OrderItems WHERE OrderId=@id ORDER BY OrderItemId",
                new SqlParameter("@id", orderId));
            itemsRepeater.DataSource = items;
            itemsRepeater.DataBind();
        }
    }
}
