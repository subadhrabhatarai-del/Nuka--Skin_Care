using System;
using System.Web.UI;

namespace Nuka__Skincare { public partial class SiteMaster :MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        bool loggedIn = Session["UserName"] != null;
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

