using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Nuka__Skincare
{
    public partial class AdminOrders : System.Web.UI.Page
    {
        private static readonly string[] AllowedStatuses = { "Pending", "Processing", "Shipped", "Delivered", "Cancelled" };
        protected void Page_Load(object sender, EventArgs e)
        {
            Auth.RequireAdmin(this);
            if (!Auth.IsAdmin) return;
            BindOrders();
        }
        private void BindOrders()
        {
            string status = Request.QueryString["status"];
            bool valid = Array.IndexOf(AllowedStatuses, status) >= 0;
            string sql = "SELECT o.OrderId,o.OrderDate,o.Status,o.Total,o.FullName,o.Phone,o.Address,o.City,o.Pincode,u.FullName AS AccountName,u.Email FROM Orders o INNER JOIN Users u ON u.UserId=o.UserId" + (valid ? " WHERE o.Status=@status" : "") + " ORDER BY o.OrderDate DESC";
            DataTable orders = valid ? Db.Query(sql, new SqlParameter("@status", status)) : Db.Query(sql);
            rptOrders.DataSource = orders; rptOrders.DataBind();
        }
        protected void rptOrders_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType != ListItemType.Item && e.Item.ItemType != ListItemType.AlternatingItem) return;
            int id = Convert.ToInt32(DataBinder.Eval(e.Item.DataItem, "OrderId"));
            Repeater items = (Repeater)e.Item.FindControl("rptItems");
            items.DataSource = Db.Query("SELECT ProductName,Quantity,UnitPrice*Quantity AS LineTotal FROM OrderItems WHERE OrderId=@id ORDER BY OrderItemId", new SqlParameter("@id", id)); items.DataBind();
            string orderStatus = Convert.ToString(DataBinder.Eval(e.Item.DataItem, "Status"));
            DropDownList ddl = (DropDownList)e.Item.FindControl("ddlStatus");
            string postedStatus = IsPostBack ? Request.Form[ddl.UniqueID] : null;
            string selectedStatus = Array.IndexOf(AllowedStatuses, postedStatus) >= 0 ? postedStatus : orderStatus;
            if (ddl.Items.FindByValue(selectedStatus) != null) ddl.SelectedValue = selectedStatus;
        }
        protected void rptOrders_ItemCommand(object sender, RepeaterCommandEventArgs e)
        {
            if (!Auth.IsAdmin) return;
            if (e.CommandName != "UpdateStatus") return;
            int id; DropDownList ddl = (DropDownList)e.Item.FindControl("ddlStatus");
            if (!Int32.TryParse(Convert.ToString(e.CommandArgument), out id) || id <= 0 || Array.IndexOf(AllowedStatuses, ddl.SelectedValue) < 0) return;
            try
            {
                Db.Exec("UPDATE Orders SET Status=@status WHERE OrderId=@id", new SqlParameter("@status", ddl.SelectedValue), new SqlParameter("@id", id));
                ShowMessage("msg-ok", "Order status updated."); BindOrders();
            }
            catch (Exception) { ShowMessage("msg-err", "Could not update order status."); BindOrders(); }
        }
        private void ShowMessage(string cssClass, string message)
        {
            lblMsg.Text = String.Empty; lblMsg.CssClass = String.Empty;
            Notify.Show(this, message, cssClass == "msg-err");
        }
    }
}
