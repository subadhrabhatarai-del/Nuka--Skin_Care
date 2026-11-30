using System;
using System.Data;
using System.Data.SqlClient;

namespace Nuka__Skincare
{
    public partial class Profile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Auth.RequireLogin(this);
            if (!IsPostBack && Auth.CurrentUserId.HasValue)
            {
                DataTable user = Db.Query("SELECT FullName,Email,Phone,SkinType FROM Users WHERE UserId=@id",
                    new SqlParameter("@id", Auth.CurrentUserId.Value));
                if (user.Rows.Count == 1)
                {
                    DataRow row = user.Rows[0];
                    txtFullName.Text = Convert.ToString(row["FullName"]);
                    txtEmail.Text = Convert.ToString(row["Email"]);
                    txtPhone.Text = Convert.ToString(row["Phone"]);
                    string skinType = Convert.ToString(row["SkinType"]);
                    if (ddlSkin.Items.FindByValue(skinType) != null) ddlSkin.SelectedValue = skinType;
                }
            }
        }

        protected void btnSaveDetails_Click(object sender, EventArgs e)
        {
            ClearMessages();
            if (!Page.IsValid) return;
            int? userId = Auth.CurrentUserId;
            if (!userId.HasValue) return;
            try
            {
                Db.Exec("UPDATE Users SET FullName=@name,Phone=@phone,SkinType=@skin WHERE UserId=@id",
                    new SqlParameter("@name", txtFullName.Text.Trim()),
                    new SqlParameter("@phone", txtPhone.Text.Trim()),
                    new SqlParameter("@skin", ddlSkin.SelectedValue),
                    new SqlParameter("@id", userId.Value));
                Session["UserName"] = txtFullName.Text.Trim();
                ShowDetailsMessage("msg-ok", "Details saved.");
            }
            catch (Exception)
            {
                ShowDetailsMessage("msg-err", "Could not save your details. Please try again.");
            }
        }

        protected void btnChangePassword_Click(object sender, EventArgs e)
        {
            ClearMessages();
            if (!Page.IsValid) return;
            int? userId = Auth.CurrentUserId;
            if (!userId.HasValue) return;
            try
            {
                DataTable user = Db.Query("SELECT PasswordHash,Salt FROM Users WHERE UserId=@id",
                    new SqlParameter("@id", userId.Value));
                if (user.Rows.Count != 1) return;
                DataRow row = user.Rows[0];
                string storedHash = Convert.ToString(row["PasswordHash"]);
                string currentPassword = txtCurrentPassword.Text;
                bool passwordMatches = storedHash.StartsWith("v2$", StringComparison.Ordinal)
                    ? Security.VerifyPassword(currentPassword, storedHash)
                    : storedHash.IndexOf(':') >= 0
                        ? Security.VerifyPassword(currentPassword, storedHash)
                        : Db.Hash(currentPassword, Convert.ToString(row["Salt"])) == storedHash;
                if (!passwordMatches)
                {
                    ShowPasswordMessage("msg-err", "Current password is incorrect. Your password was not changed.");
                    return;
                }
                if (String.Equals(txtCurrentPassword.Text, txtNewPassword.Text, StringComparison.Ordinal))
                {
                    ShowPasswordMessage("msg-err", "Choose a different password.");
                    return;
                }
                Db.Exec("UPDATE Users SET PasswordHash=@hash WHERE UserId=@id",
                    new SqlParameter("@hash", Security.HashPassword(txtNewPassword.Text)),
                    new SqlParameter("@id", userId.Value));
                ShowPasswordMessage("msg-ok", "Password updated.");
                txtCurrentPassword.Text = txtNewPassword.Text = txtConfirmPassword.Text = String.Empty;
            }
            catch (Exception)
            {
                ShowPasswordMessage("msg-err", "Could not update password. Please try again.");
            }
        }

        private void ClearMessages()
        {
            lblDetails.Text = String.Empty;
            lblDetails.CssClass = String.Empty;
            lblPassword.Text = String.Empty;
            lblPassword.CssClass = String.Empty;
        }

        private void ShowDetailsMessage(string cssClass, string message)
        {
            lblDetails.CssClass = cssClass;
            lblDetails.Text = message;
            ClientScript.RegisterStartupScript(GetType(), "profileDetailsMessage", "window.location.hash='details';", true);
        }

        private void ShowPasswordMessage(string cssClass, string message)
        {
            lblPassword.CssClass = cssClass;
            lblPassword.Text = message;
            ClientScript.RegisterStartupScript(GetType(), "profilePasswordMessage", "window.location.hash='password';", true);
        }
    }
}
