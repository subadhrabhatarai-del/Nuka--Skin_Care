using System;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.IO;
using System.Text.RegularExpressions;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Nuka__Skincare
{
    public partial class AdminProducts : System.Web.UI.Page
    {
        private static readonly string[] ImageExtensions = { ".jpg", ".jpeg", ".png", ".webp" };
        protected void Page_Load(object sender, EventArgs e)
        {
            Auth.RequireAdmin(this);
            if (!Auth.IsAdmin) return;
            BindProducts();
        }
        private void BindProducts()
        {
            rptProducts.DataSource = Db.Query("SELECT ProductId,Name,Category,Price,Image,IsActive FROM Products ORDER BY Name");
            rptProducts.DataBind();
        }
        protected void rptProducts_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType != ListItemType.Item && e.Item.ItemType != ListItemType.AlternatingItem) return;
            Button toggle = (Button)e.Item.FindControl("btnToggleRow");
            toggle.Text = Convert.ToBoolean(DataBinder.Eval(e.Item.DataItem, "IsActive")) ? "Deactivate" : "Activate";
        }
        protected void rptProducts_ItemCommand(object sender, RepeaterCommandEventArgs e)
        {
            if (!Auth.IsAdmin) return;
            int id;
            if (!Int32.TryParse(Convert.ToString(e.CommandArgument), out id) || id <= 0) return;
            if (e.CommandName == "EditProduct")
            {
                DataTable product = Db.Query("SELECT ProductId,Name,Category,Description,Price,Image FROM Products WHERE ProductId=@id", new SqlParameter("@id", id));
                if (product.Rows.Count == 1)
                {
                    DataRow row = product.Rows[0]; hfProductId.Value = id.ToString(CultureInfo.InvariantCulture);
                    ViewState["EditedProductId"] = id;
                    txtName.Text = Convert.ToString(row["Name"]); txtCategory.Text = Convert.ToString(row["Category"]);
                    txtDescription.Text = Convert.ToString(row["Description"]); txtPrice.Text = Convert.ToDecimal(row["Price"]).ToString(CultureInfo.InvariantCulture);
                    hfExistingImage.Value = Convert.ToString(row["Image"]); litFormTitle.Text = "Edit product";
                    ShowMessage("msg-ok", "Product loaded for editing.");
                    ScrollTo("productForm");
                }
                BindProducts();
                return;
            }
            if (e.CommandName == "ToggleProduct")
            {
                try { Db.Exec("UPDATE Products SET IsActive=CASE WHEN IsActive=1 THEN 0 ELSE 1 END WHERE ProductId=@id", new SqlParameter("@id", id)); ShowMessage("msg-ok", "Product availability updated."); ScrollTo("productTable"); }
                catch (Exception) { ShowMessage("msg-err", "Could not update product availability."); }
                BindProducts(); return;
            }
            if (e.CommandName == "DeleteProduct")
            {
                try
                {
                    int used = Convert.ToInt32(Db.Scalar("SELECT COUNT(*) FROM OrderItems WHERE ProductId=@id", new SqlParameter("@id", id)));
                    if (used > 0)
                    {
                        Db.Exec("UPDATE Products SET IsActive=0 WHERE ProductId=@id", new SqlParameter("@id", id));
                        ShowMessage("msg-ok", "This product appears in order history, so it was deactivated instead of deleted.");
                    }
                    else
                    {
                        Db.Exec("DELETE FROM CartItems WHERE ProductId=@id", new SqlParameter("@id", id));
                        Db.Exec("DELETE FROM Products WHERE ProductId=@id", new SqlParameter("@id", id));
                        ShowMessage("msg-ok", "Product deleted.");
                    }
                    ScrollTo("productTable");
                    BindProducts();
                }
                catch (Exception) { ShowMessage("msg-err", "Could not delete the product."); BindProducts(); }
            }
        }
        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Auth.IsAdmin) return;
            if (!Page.IsValid) return;
            string name = txtName.Text.Trim(), category = txtCategory.Text.Trim(), description = txtDescription.Text.Trim();
            decimal price;
            if (name.Length == 0 || name.Length > 150 || category.Length == 0 || category.Length > 60 || description.Length == 0 || description.Length > 400 ||
                !Decimal.TryParse(txtPrice.Text, NumberStyles.Number, CultureInfo.InvariantCulture, out price) || price <= 0 || price > 99999999.99m)
            { ShowMessage("msg-err", "Check the product details and price."); return; }

            int productId;
            int viewStateProductId = ViewState["EditedProductId"] == null ? 0 : Convert.ToInt32(ViewState["EditedProductId"]);
            if (!Int32.TryParse(hfProductId.Value, out productId) || productId < 0 || productId != viewStateProductId) { ShowMessage("msg-err", "Invalid product selection."); return; }
            string image = String.Empty;
            try
            {
                if (productId > 0)
                {
                    object existing = Db.Scalar("SELECT Image FROM Products WHERE ProductId=@id", new SqlParameter("@id", productId));
                    if (existing == null || existing == DBNull.Value) { ShowMessage("msg-err", "Product not found."); return; }
                    image = Convert.ToString(existing);
                }
                if (uploadImage.HasFile)
                {
                    string extension = Path.GetExtension(uploadImage.FileName).ToLowerInvariant();
                    if (Array.IndexOf(ImageExtensions, extension) < 0 || uploadImage.PostedFile.ContentLength <= 0 || uploadImage.PostedFile.ContentLength > 2 * 1024 * 1024)
                    { ShowMessage("msg-err", "Choose a JPG, JPEG, PNG or WEBP image no larger than 2 MB."); return; }
                    string safeName = "p-" + DateTime.UtcNow.ToString("yyyyMMddHHmmssfff", CultureInfo.InvariantCulture) + "-" + Guid.NewGuid().ToString("N") + extension;
                    if (!Regex.IsMatch(safeName, "\\A[a-zA-Z0-9-]+\\.(jpg|jpeg|png|webp)\\z")) { ShowMessage("msg-err", "Invalid image filename."); return; }
                    uploadImage.SaveAs(Server.MapPath("~/Images/" + safeName)); image = safeName;
                }
                else if (productId == 0)
                { ShowMessage("msg-err", "Choose an image for the new product."); return; }

                SqlParameter priceParameter = new SqlParameter("@price", SqlDbType.Decimal) { Precision = 10, Scale = 2, Value = price };
                if (productId == 0)
                    Db.Exec("INSERT INTO Products(Name,Category,Description,Price,Image,IsActive) VALUES(@name,@category,@description,@price,@image,1)", new SqlParameter("@name", name), new SqlParameter("@category", category), new SqlParameter("@description", description), priceParameter, new SqlParameter("@image", image));
                else
                    Db.Exec("UPDATE Products SET Name=@name,Category=@category,Description=@description,Price=@price,Image=@image WHERE ProductId=@id", new SqlParameter("@name", name), new SqlParameter("@category", category), new SqlParameter("@description", description), priceParameter, new SqlParameter("@image", image), new SqlParameter("@id", productId));
                ClearForm(); ShowMessage("msg-ok", "Product saved."); BindProducts(); ScrollTo("productTable");
            }
            catch (Exception) { ShowMessage("msg-err", "Could not save the product. Check the database and image settings."); }
        }
        protected void btnCancel_Click(object sender, EventArgs e)
        {
            if (!Auth.IsAdmin) return;
            ClearForm(); lblMsg.Text = String.Empty; lblMsg.CssClass = String.Empty; ScrollTo("productTable");
        }
        private void ClearForm()
        {
            ViewState.Remove("EditedProductId");
            hfProductId.Value = "0"; hfExistingImage.Value = String.Empty; txtName.Text = txtCategory.Text = txtDescription.Text = txtPrice.Text = String.Empty; litFormTitle.Text = "Add product";
        }
        private void ShowMessage(string css, string message)
        {
            lblMsg.Text = String.Empty; lblMsg.CssClass = String.Empty;
            Notify.Show(this, message, css == "msg-err");
        }
        private void ScrollTo(string elementId)
        {
            string serializedId = new System.Web.Script.Serialization.JavaScriptSerializer().Serialize(elementId);
            string script = "window.addEventListener('load',function(){setTimeout(function(){var el=document.getElementById(" + serializedId + ");if(el){if(typeof window.nukaScrollTo==='function')window.nukaScrollTo(el);else el.scrollIntoView({behavior:'smooth',block:'start'});}},350);});";
            ClientScript.RegisterStartupScript(GetType(), "AdminProductScroll_" + Guid.NewGuid().ToString("N"), script, true);
        }
    }
}
