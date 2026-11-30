namespace Nuka__Skincare
{
    public partial class Checkout
    {
        protected global::System.Web.UI.WebControls.Label lblMsg;
        protected global::System.Web.UI.WebControls.ValidationSummary vsCheckout;
        protected global::System.Web.UI.WebControls.TextBox txtFullName;
        protected global::System.Web.UI.WebControls.RequiredFieldValidator rfvFullName;
        protected global::System.Web.UI.WebControls.TextBox txtPhone;
        protected global::System.Web.UI.WebControls.RequiredFieldValidator rfvPhone;
        protected global::System.Web.UI.WebControls.RegularExpressionValidator revPhone;
        protected global::System.Web.UI.WebControls.TextBox txtAddress;
        protected global::System.Web.UI.WebControls.RequiredFieldValidator rfvAddress;
        protected global::System.Web.UI.WebControls.TextBox txtCity;
        protected global::System.Web.UI.WebControls.RequiredFieldValidator rfvCity;
        protected global::System.Web.UI.WebControls.TextBox txtPincode;
        protected global::System.Web.UI.WebControls.RequiredFieldValidator rfvPincode;
        protected global::System.Web.UI.WebControls.RegularExpressionValidator revPincode;
        protected global::System.Web.UI.WebControls.Button btnPlace;
        protected global::System.Web.UI.WebControls.Repeater rptCheckout;
        protected global::System.Web.UI.WebControls.Literal litCheckoutTotal;
    }
}
