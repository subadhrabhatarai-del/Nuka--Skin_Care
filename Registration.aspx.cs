using System;
using System.Data.SqlClient;

namespace Nuka__Skincare { public partial class Registration : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e) { }

    protected void btnReg_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;
        try
        {
            int exists = Convert.ToInt32(Db.Scalar("SELECT COUNT(*) FROM Users WHERE Email=@e",
                new SqlParameter("@e", txtEmail.Text.Trim())));
            if (exists > 0)
            {
                lblMsg.CssClass = "msg-err"; lblMsg.Text = "This email is already registered."; return;
            }
            string salt = Db.NewSalt();
            Db.Exec("INSERT INTO Users(FullName,Email,Phone,SkinType,PasswordHash,Salt) VALUES(@n,@e,@p,@s,@h,@salt)",
                new SqlParameter("@n", txtName.Text.Trim()),
                new SqlParameter("@e", txtEmail.Text.Trim()),
                new SqlParameter("@p", txtPhone.Text.Trim()),
                new SqlParameter("@s", ddlSkin.SelectedValue),
                new SqlParameter("@h", Security.HashPassword(txtPass.Text)),
                new SqlParameter("@salt", salt));
            lblMsg.CssClass = "msg-ok"; lblMsg.Text = "Registration successful! You can login now.";
        }
        catch (Exception)
        {
            lblMsg.CssClass = "msg-err"; lblMsg.Text = "Could not register. Check the database connection.";
        }
    }
}
}

