using System;
using System.Web.UI;
using System.Linq;

namespace Nuka__Skincare { public partial class SiteMaster :MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // Prevent browser caches from restoring a page with a previous account name
        // after logout or account switching.
        Response.Cache.SetCacheability(System.Web.HttpCacheability.NoCache);
        Response.Cache.SetNoStore();
        Response.Cache.SetExpires(DateTime.UtcNow.AddDays(-1));

        bool loggedIn = Session["UserId"] != null && Session["UserName"] != null;
        if (!loggedIn)
        {
            Session.Remove("UserId");
            Session.Remove("UserName");
        }
        var cart = Session["NukaCart"] as System.Collections.Generic.List<CartLine>;
        lblCartCount.Text = cart == null ? "0" : cart.Sum(line => line.Quantity).ToString();
        phGuest.Visible = !loggedIn;
        phUser.Visible = loggedIn;
        if (loggedIn) lblUser.Text = Session["UserName"].ToString();
    }

    protected void btnLogout_Click(object sender, EventArgs e)
    {
        // Keep NukaCart and other non-authentication session data intact.
        Session.Remove("UserId");
        Session.Remove("UserName");
        Session.Remove("Role");
        Response.Redirect("Default.aspx");
    }
}
}

