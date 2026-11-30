using System;
using System.Data;
using System.Data.SqlClient;

namespace Nuka__Skincare { public partial class Login : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e) { }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        // A submitted login attempt must not keep displaying an earlier identity if
        // validation or credential verification fails. The cart is stored separately.
        Session.Remove("UserId");
        Session.Remove("UserName");
        Session.Remove("Role");

        if (!Page.IsValid) return;
        try
        {
            DataTable dt = Db.Query("SELECT UserId,FullName,PasswordHash,Salt,Role FROM Users WHERE Email=@e",
                new SqlParameter("@e", txtEmail.Text.Trim()));
            if (dt.Rows.Count == 1)
            {
                var r = dt.Rows[0];
                string storedHash = r["PasswordHash"].ToString();
                bool passwordMatches = storedHash.StartsWith("v2$", StringComparison.Ordinal)
                    ? Security.VerifyPassword(txtPass.Text, storedHash)
                    : storedHash.IndexOf(':') >= 0
                        ? Security.VerifyPassword(txtPass.Text, storedHash)
                        : Db.Hash(txtPass.Text, r["Salt"].ToString()) == storedHash;
                if (passwordMatches)
                {
                    if (Security.NeedsRehash(storedHash))
                        Db.Exec("UPDATE Users SET PasswordHash=@h WHERE UserId=@id",
                            new SqlParameter("@h", Security.HashPassword(txtPass.Text)),
                            new SqlParameter("@id", r["UserId"]));
                    CartStore.MergeOnLogin(Session, Convert.ToInt32(r["UserId"]));
                    Session["UserId"] = r["UserId"];
                    Session["UserName"] = r["FullName"].ToString();
                    Session["Role"] = r["Role"].ToString();
                    string returnUrl = Request.QueryString["returnUrl"];
                    Response.Redirect(IsLocalRelativeUrl(returnUrl) ? returnUrl : "Default.aspx");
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

    private static bool IsLocalRelativeUrl(string url)
    {
        if (String.IsNullOrWhiteSpace(url) || url != url.Trim() ||
            url.IndexOf("://", StringComparison.Ordinal) >= 0 ||
            url.IndexOf('\\') >= 0)
            return false;

        foreach (char character in url)
            if (Char.IsControl(character)) return false;

        if (url.StartsWith("/", StringComparison.Ordinal))
            return !url.StartsWith("//", StringComparison.Ordinal);

        int queryIndex = url.IndexOf('?');
        string pageName = queryIndex >= 0 ? url.Substring(0, queryIndex) : url;
        if (pageName.Length == 0) return false;
        foreach (char character in pageName)
            if (!(Char.IsLetterOrDigit(character) || character == '.' || character == '_' || character == '-'))
                return false;
        return true;
    }
}
}

