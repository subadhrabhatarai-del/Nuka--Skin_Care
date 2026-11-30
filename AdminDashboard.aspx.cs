using System;
using System.Data;

namespace Nuka__Skincare
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        protected int UsersCount, ProductsCount, OrdersCount, PendingCount, MessagesCount;
        protected string Revenue = "0.00";
        protected void Page_Load(object sender, EventArgs e)
        {
            Auth.RequireAdmin(this);
            if (!Auth.IsAdmin) return;
            UsersCount = Convert.ToInt32(Db.Scalar("SELECT COUNT(*) FROM Users"));
            ProductsCount = Convert.ToInt32(Db.Scalar("SELECT COUNT(*) FROM Products WHERE IsActive=1"));
            OrdersCount = Convert.ToInt32(Db.Scalar("SELECT COUNT(*) FROM Orders"));
            PendingCount = Convert.ToInt32(Db.Scalar("SELECT COUNT(*) FROM Orders WHERE Status='Pending'"));
            Revenue = Convert.ToDecimal(Db.Scalar("SELECT COALESCE(SUM(Total),0) FROM Orders WHERE Status<>'Cancelled'")).ToString("N2");
            MessagesCount = Convert.ToInt32(Db.Scalar("SELECT COUNT(*) FROM ContactMessages"));
            DataTable recent = Db.Query("SELECT TOP 5 OrderId,FullName,OrderDate,Status,Total FROM Orders ORDER BY OrderDate DESC");
            rptRecent.DataSource = recent;
            DataBind();
        }
    }
}
