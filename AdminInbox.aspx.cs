using System;
using System.Data;

namespace Nuka__Skincare
{
    public partial class AdminInbox : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Auth.RequireAdmin(this);
            if (!Auth.IsAdmin) return;
            rptContacts.DataSource = Db.Query("SELECT TOP 100 FullName,Email,Subject,Message,SentOn FROM ContactMessages ORDER BY SentOn DESC"); rptContacts.DataBind();
            rptConsults.DataSource = Db.Query("SELECT TOP 100 FullName,Contact,Doctor,Concern,Message,SentOn FROM Consultations ORDER BY SentOn DESC"); rptConsults.DataBind();
            rptNewsletter.DataSource = Db.Query("SELECT TOP 100 Email,SubscribedOn FROM Newsletter ORDER BY SubscribedOn DESC"); rptNewsletter.DataBind();
        }
    }
}
