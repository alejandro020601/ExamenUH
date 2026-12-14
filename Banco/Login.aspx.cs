using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Banco.CapaPresentacion
{
    public partial class Inicio : System.Web.UI.Page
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
                lblBienvenida.Text = "Hola, " + Convert.ToString(Session["Nombre"]);
                bool esAdministrador = Convert.ToInt32(Session["IdRol"]) == 1;
                phAdministrador.Visible = esAdministrador;
                phEstudiante.Visible = !esAdministrador;

                if (!esAdministrador)
                {
                    int idUsuario = Convert.ToInt32(Session["IdUsuario"]);
                    int intento = LogicaExamen.ObtenerIntentoActivo(idUsuario);
                    if (intento > 0)
                    {
                        Session["IdIntento"] = intento;
                        btnComenzar.Text = "Continuar examen";
                    }
                    else
                    {
                        Session.Remove("IdIntento");
                        Session["IndicePregunta"] = 0;
                        btnComenzar.Text = "Comenzar examen";
                    }
                }
            }
        }

        protected void btnComenzar_Click(object sender, EventArgs e)
        {
            try
            {
                int idUsuario = Convert.ToInt32(Session["IdUsuario"]);
                int idIntento = LogicaExamen.ObtenerIntentoActivo(idUsuario);
                if (idIntento == 0)
                {
                    idIntento = LogicaExamen.IniciarIntento(idUsuario, 10);
                    Session["IndicePregunta"] = 0;
                }

                if (idIntento == 0)
                {
                    lblMensaje.Text = "No hay suficientes preguntas activas para iniciar el examen.";
                    return;
                }

                Session["IdIntento"] = idIntento;
                Response.Redirect("~/CapaPresentacion/Examen.aspx");
            }
            catch (Exception)
            {
                lblMensaje.Text = "No se pudo iniciar el examen. Revise la conexion.";
            }
        }
    }
}