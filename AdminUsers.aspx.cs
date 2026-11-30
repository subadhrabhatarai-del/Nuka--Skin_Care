using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Nuka__Skincare
{
    public partial class AdminUsers : System.Web.UI.Page
    {
        protected int CurrentUserId { get { return Auth.CurrentUserId ?? -1; } }
        protected void Page_Load(object sender, EventArgs e)
        {
            Auth.RequireAdmin(this);
            if (!Auth.IsAdmin) return;
            BindUsers();
        }
        private void BindUsers()
        {
            DataTable users = Db.Query("SELECT u.UserId,u.FullName,u.Email,u.Phone,u.SkinType,u.Role,u.CreatedOn,COUNT(o.OrderId) AS OrderCount FROM Users u LEFT JOIN Orders o ON o.UserId=u.UserId GROUP BY u.UserId,u.FullName,u.Email,u.Phone,u.SkinType,u.Role,u.CreatedOn ORDER BY u.CreatedOn DESC");
            rptUsers.DataSource = users; rptUsers.DataBind();
        }
        protected void rptUsers_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType != ListItemType.Item && e.Item.ItemType != ListItemType.AlternatingItem) return;
            int userId = Convert.ToInt32(DataBinder.Eval(e.Item.DataItem, "UserId"));
            string role = Convert.ToString(DataBinder.Eval(e.Item.DataItem, "Role"));
            Button toggle = (Button)e.Item.FindControl("btnToggleRole");
            toggle.Text = role == "Admin" ? "Make customer" : "Make admin";
            toggle.Enabled = userId != CurrentUserId;
            toggle.OnClientClick = role == "Admin"
                ? "return confirm('Make this user a customer?');"
                : "return confirm('Make this user an admin?');";
        }
        protected void rptUsers_ItemCommand(object sender, RepeaterCommandEventArgs e)
        {
            if (!Auth.IsAdmin) return;
            if (e.CommandName != "ToggleRole") return;
            int id;
            if (!Int32.TryParse(Convert.ToString(e.CommandArgument), out id) || id <= 0 || id == CurrentUserId) return;
            try
            {
                Db.Exec("UPDATE Users SET Role=CASE WHEN Role='Admin' THEN 'Customer' ELSE 'Admin' END WHERE UserId=@id AND Role IN ('Admin','Customer')", new SqlParameter("@id", id));
                ShowMessage("msg-ok", "User role updated."); BindUsers();
            }
            catch (Exception) { ShowMessage("msg-err", "Could not update the user role."); BindUsers(); }
        }
        private void ShowMessage(string cssClass, string message)
        {
            lblMsg.Text = String.Empty; lblMsg.CssClass = String.Empty;
            Notify.Show(this, message, cssClass == "msg-err");
        }
    }
}
