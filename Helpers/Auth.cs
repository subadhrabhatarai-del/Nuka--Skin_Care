using System;
using System.Globalization;
using System.Web;
using System.Web.UI;

namespace Nuka__Skincare
{
    public static class Auth
    {
        public static bool IsLoggedIn
        {
            get
            {
                HttpContext context = HttpContext.Current;
                return context != null && context.Session != null && context.Session["UserId"] != null;
            }
        }

        public static int? CurrentUserId
        {
            get
            {
                HttpContext context = HttpContext.Current;
                if (context == null || context.Session == null || context.Session["UserId"] == null)
                    return null;

                int userId;
                return int.TryParse(Convert.ToString(context.Session["UserId"], CultureInfo.InvariantCulture), out userId)
                    ? (int?)userId
                    : null;
            }
        }

        public static bool IsAdmin
        {
            get
            {
                HttpContext context = HttpContext.Current;
                return context != null && context.Session != null &&
                    String.Equals(context.Session["Role"] as string, "Admin", StringComparison.Ordinal);
            }
        }

        public static void RequireLogin(Page page)
        {
            if (page == null) throw new ArgumentNullException("page");
            if (IsLoggedIn) return;

            string localUrl = page.Request.Url.PathAndQuery;
            string loginUrl = page.ResolveUrl("~/Login.aspx") + "?returnUrl=" + HttpUtility.UrlEncode(localUrl);
            page.Response.Redirect(loginUrl, false);
            HttpContext.Current.ApplicationInstance.CompleteRequest();
        }

        public static void RequireAdmin(Page page)
        {
            RequireLogin(page);
            if (!IsLoggedIn) return;
            if (IsAdmin) return;

            page.Response.Redirect(page.ResolveUrl("~/Default.aspx"), false);
            HttpContext.Current.ApplicationInstance.CompleteRequest();
        }
    }
}
