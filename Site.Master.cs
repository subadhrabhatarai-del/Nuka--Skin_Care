using System;
using System.Web.UI;
using System.Linq;

namespace Nuka__Skincare { public partial class SiteMaster :MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        bool loggedIn = Session["UserName"] != null;
        var cart = Session["NukaCart"] as System.Collections.Generic.List<CartLine>;
        lblCartCount.Text = cart == null ? "0" : cart.Sum(line => line.Quantity).ToString();
        phGuest.Visible = !loggedIn;
        phUser.Visible = loggedIn;
        if (loggedIn) lblUser.Text = Server.HtmlEncode(Session["UserName"].ToString());
    }

    protected void btnLogout_Click(object sender, EventArgs e)
    {
        Session.Clear(); Session.Abandon();
        Response.Redirect("Default.aspx");
    }
}
}

