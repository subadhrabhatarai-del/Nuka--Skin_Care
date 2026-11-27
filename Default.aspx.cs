using System;
using System.Data;
using System.Data.SqlClient;

namespace Nuka__Skincare { public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            DataTable dt = Db.GetProducts();
            string q = (Request.QueryString["q"] ?? "").Trim();
            if (q.Length > 0)
            {
                DataTable found = dt.Clone();
                foreach (DataRow r in dt.Rows)
                {
                    string all = r["Name"] + " " + r["Category"] + " " + r["Description"];
                    if (all.IndexOf(q, StringComparison.OrdinalIgnoreCase) >= 0) found.ImportRow(r);
                }
                lblSearch.Text = found.Rows.Count > 0
                    ? "Showing " + found.Rows.Count + " result(s) for &ldquo;" + Server.HtmlEncode(q) + "&rdquo; &nbsp;<a href='Default.aspx#products'>Clear</a>"
                    : "No products found for &ldquo;" + Server.HtmlEncode(q) + "&rdquo; &nbsp;<a href='Default.aspx#products'>Show all</a>";
                dt = found;
            }
            rptProducts.DataSource = dt;
            rptProducts.DataBind();
        }
    }

    protected void btnNews_Click(object sender, EventArgs e)
    {
        if (!string.IsNullOrWhiteSpace(txtNews.Text))
        {
            lblNews.Text = "Thank you for subscribing, glow girl! ðŸ’—";
            txtNews.Text = "";
        }
    }

    protected void btnConsult_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;
        try
        {
            Db.Exec("INSERT INTO Consultations(FullName,Contact,Doctor,Concern,Message) VALUES(@n,@c,@d,@k,@m)",
                new SqlParameter("@n", txtCName.Text.Trim()),
                new SqlParameter("@c", txtCContact.Text.Trim()),
                new SqlParameter("@d", ddlDoctor.SelectedValue),
                new SqlParameter("@k", ddlConcern.SelectedValue),
                new SqlParameter("@m", txtCMsg.Text.Trim()));
            lblConsult.CssClass = "msg-ok";
            lblConsult.Text = "Thank you! " + ddlDoctor.SelectedValue + " will reply within 24 hours. ðŸ’—";
            txtCName.Text = txtCContact.Text = txtCMsg.Text = "";
        }
        catch (Exception)
        {
            lblConsult.CssClass = "msg-err"; lblConsult.Text = "Could not send. Please try again.";
        }
    }
}
}

