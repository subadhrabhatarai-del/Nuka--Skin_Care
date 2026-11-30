using System;
using System.Web.Script.Serialization;
using System.Web.UI;

namespace Nuka__Skincare
{
    public static class Notify
    {
        public static void Show(Page page, string message, bool isError = false)
        {
            if (page == null) throw new ArgumentNullException("page");
            string serializedMessage = new JavaScriptSerializer().Serialize(message ?? String.Empty);
            string type = isError ? "error" : "ok";
            string script = "window.addEventListener('load',function(){if(typeof window.nukaToast==='function'){window.nukaToast(" + serializedMessage + ", '" + type + "');}else{alert(" + serializedMessage + ");}});";
            page.ClientScript.RegisterStartupScript(page.GetType(), "Notify_" + Guid.NewGuid().ToString("N"), script, true);
        }
    }
}
