using Banco.CapaLogica;
using System;

namespace Banco.CapaPresentacion
{
    public partial class Historial : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["IdUsuario"] == null)
            {
                Response.Redirect("~/CapaPresentacion/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                try
                {
                    int idUsuario = Convert.ToInt32(Session["IdUsuario"]);
                    bool esAdministrador = Convert.ToInt32(Session["IdRol"]) == 1;
                    if (esAdministrador)
                    {
                        lblDescripcion.Text = "Todos los intentos finalizados de la plataforma.";
                    }
                    else
                    {
                        lblDescripcion.Text = "Tus examenes y resultados anteriores.";
                    }
                    gvHistorial.DataSource = LogicaExamen.ObtenerHistorial(idUsuario, esAdministrador);
                    gvHistorial.DataBind();
                }
                catch (Exception)
                {
                    lblMensaje.Text = "No fue posible cargar el historial.";
                }
            }
        }
    }
}
