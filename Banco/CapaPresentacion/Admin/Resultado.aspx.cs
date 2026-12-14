using Banco.CapaDatos.Entidades;
using Banco.CapaLogica;
using System;
using System.Collections.Generic;

namespace Banco.CapaPresentacion
{
    public partial class Resultado : System.Web.UI.Page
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
                    int idIntento = Convert.ToInt32(Request.QueryString["id"]);
                    int idUsuario = Convert.ToInt32(Session["IdUsuario"]);
                    bool esAdministrador = Convert.ToInt32(Session["IdRol"]) == 1;
                    Intento intento = LogicaExamen.ObtenerResultado(idIntento, idUsuario, esAdministrador);

                    if (intento == null)
                    {
                        lblMensaje.Text = "El resultado no existe o no tiene permiso para consultarlo.";
                        return;
                    }

                    List<PreguntaExamen> detalle = LogicaExamen.ObtenerDetalleResultado(idIntento, idUsuario, esAdministrador);
                    int correctas = 0;
                    int i;
                    for (i = 0; i < detalle.Count; i++)
                    {
                        if (detalle[i].EsCorrecta) correctas++;
                    }

                    lblNota.Text = intento.Nota.ToString("0.00") + "/100";
                    if (intento.Aprobado)
                    {
                        lblEstado.Text = "Aprobado";
                        lblEstado.CssClass = "status-pass";
                    }
                    else
                    {
                        lblEstado.Text = "Reprobado";
                        lblEstado.CssClass = "status-fail";
                    }
                    lblCorrectas.Text = correctas.ToString();
                    lblIncorrectas.Text = (detalle.Count - correctas).ToString();
                    lblVariante.Text = intento.Variante;
                    lblNombre.Text = intento.Nombre;
                    gvDetalle.DataSource = detalle;
                    gvDetalle.DataBind();
                    phResultado.Visible = true;
                }
                catch (Exception)
                {
                    lblMensaje.Text = "No fue posible cargar el resultado. Revise el numero del intento.";
                }
            }
        }
    }
}
