using System;
using System.Web.UI;

namespace Banco.CapaPresentacion
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string ruta = Request.AppRelativeCurrentExecutionFilePath.ToLower();
            bool esLogin = ruta.EndsWith("login.aspx");

            if (esLogin)
            {
                phNavegacion.Visible = false;
                return;
            }

            if (Session["IdUsuario"] == null)
            {
                Response.Redirect("~/CapaPresentacion/Login.aspx");
                return;
            }

            phNavegacion.Visible = true;
            phAdmin.Visible = Convert.ToInt32(Session["IdRol"]) == 1;
            lblNombre.Text = Convert.ToString(Session["Nombre"]);
        }

        protected void btnCerrarSesion_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/CapaPresentacion/Login.aspx");
        }
    }
}
