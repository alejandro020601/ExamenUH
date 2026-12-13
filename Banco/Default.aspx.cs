using System;

namespace Banco
{
    public partial class DefaultPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Response.Redirect("~/CapaPresentacion/Login.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }
    }
}
