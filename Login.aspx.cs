using System;
using System.Data;
using System.Data.SqlClient;

namespace Nuka__Skincare { public partial class Login : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e) { }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;
        try
        {
            DataTable dt = Db.Query("SELECT UserId,FullName,PasswordHash,Salt FROM Users WHERE Email=@e",
                new SqlParameter("@e", txtEmail.Text.Trim()));
            if (dt.Rows.Count == 1)
            {
                var r = dt.Rows[0];
                if (Db.Hash(txtPass.Text, r["Salt"].ToString()) == r["PasswordHash"].ToString())
                {
                    Session["UserId"] = r["UserId"];
                    Session["UserName"] = r["FullName"].ToString();
                    Response.Redirect("Default.aspx");
                    return;
                }
            }
            lblMsg.CssClass = "msg-err"; lblMsg.Text = "Invalid email or password.";
        }
        catch (System.Threading.ThreadAbortException) { throw; }
        catch (Exception)
        {
            lblMsg.CssClass = "msg-err"; lblMsg.Text = "Could not connect to the database.";
        }
    }
}
}

