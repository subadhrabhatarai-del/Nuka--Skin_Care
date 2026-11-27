using System;
using System.Data.SqlClient;

namespace Nuka__Skincare { public partial class Contact : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e) { }

    protected void btnSend_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;
        try
        {
            Db.Exec("INSERT INTO ContactMessages(FullName,Email,Subject,Message) VALUES(@n,@e,@s,@m)",
                new SqlParameter("@n", txtName.Text.Trim()),
                new SqlParameter("@e", txtEmail.Text.Trim()),
                new SqlParameter("@s", txtSubject.Text.Trim()),
                new SqlParameter("@m", txtMessage.Text.Trim()));
            lblMsg.CssClass = "msg-ok"; lblMsg.Text = "Thank you! Your message has been sent. ðŸ’—";
            txtName.Text = txtEmail.Text = txtSubject.Text = txtMessage.Text = "";
        }
        catch (Exception)
        {
            lblMsg.CssClass = "msg-err"; lblMsg.Text = "Sorry, something went wrong. Please try again.";
        }
    }
}
}

