using Banco.CapaDatos.Entidades;
using Banco.CapaLogica;
using Banco.CapaPresentacion;
using System;
using System.Collections.Generic;
using System.Data.SqlClient;

namespace Banco.CapaPresentacion.Admin
{
    public partial class Preguntas : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!SeguridadPagina.ValidarAdministrador(this)) return;
            if (!IsPostBack) CargarPreguntas();
        }

        private void CargarPreguntas()
        {
            gvPreguntas.DataSource = LogicaCatalogos.ListarPreguntas();
            gvPreguntas.DataBind();
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            try
            {
                if (String.IsNullOrEmpty(txtPregunta.Text))
                {
                    lblMensaje.Text = "Escriba el enunciado de la pregunta.";
                    return;
                }

                string[] lineas = txtRespuestas.Text.Split('\n');
                List<Respuesta> respuestas = new List<Respuesta>();
                int i;
                for (i = 0; i < lineas.Length; i++)
                {
                    string descripcion = lineas[i].Replace("\r", "");
                    if (descripcion != "")
                    {
                        Respuesta respuesta = new Respuesta();
                        respuesta.Descripcion = descripcion;
                        respuesta.Correcta = false;
                        respuestas.Add(respuesta);
                    }
                }

                if (respuestas.Count < 2)
                {
                    lblMensaje.Text = "Escriba al menos dos respuestas, una por linea.";
                    return;
                }

                int numeroCorrecta = 0;
                try
                {
                    numeroCorrecta = Convert.ToInt32(txtNumeroCorrecta.Text);
                }
                catch (Exception)
                {
                    lblMensaje.Text = "Escriba el numero de la respuesta correcta.";
                    return;
                }
                if (numeroCorrecta < 1 || numeroCorrecta > respuestas.Count)
                {
                    lblMensaje.Text = "El numero de la respuesta correcta no existe.";
                    return;
                }

                respuestas[numeroCorrecta - 1].Correcta = true;

                int resultado = LogicaCatalogos.GuardarPregunta(Convert.ToInt32(hfIdPregunta.Value), txtPregunta.Text,
                    respuestas, chkActiva.Checked);
                if (resultado == -1)
                {
                    lblMensaje.Text = "No se puede modificar una pregunta que ya forma parte de un intento.";
                    return;
                }
                lblMensaje.Text = "Pregunta y respuestas guardadas correctamente.";
                Limpiar();
                CargarPreguntas();
            }
            catch (SqlException)
            {
                lblMensaje.Text = "No se pudo guardar la pregunta. Revise los datos e intente de nuevo.";
            }
            catch (Exception)
            {
                lblMensaje.Text = "No se pudo guardar la pregunta.";
            }
        }

        protected void btnLimpiar_Click(object sender, EventArgs e)
        {
            Limpiar();
        }

        private void Limpiar()
        {
            hfIdPregunta.Value = "0";
            txtPregunta.Text = "";
            txtRespuestas.Text = "";
            txtNumeroCorrecta.Text = "";
            chkActiva.Checked = true;
            gvPreguntas.SelectedIndex = -1;
        }

        protected void gvPreguntas_SelectedIndexChanged(object sender, EventArgs e)
        {
            int idPregunta = Convert.ToInt32(gvPreguntas.SelectedDataKey.Values["IdPregunta"]);
            hfIdPregunta.Value = idPregunta.ToString();
            txtPregunta.Text = gvPreguntas.SelectedRow.Cells[1].Text;
            chkActiva.Checked = Convert.ToBoolean(gvPreguntas.SelectedDataKey.Values["Activa"]);

            txtRespuestas.Text = "";
            txtNumeroCorrecta.Text = "";
            List<Respuesta> respuestas = LogicaCatalogos.ObtenerRespuestasPregunta(idPregunta);
            int i;
            for (i = 0; i < respuestas.Count; i++)
            {
                if (i > 0) txtRespuestas.Text += "\r\n";
                txtRespuestas.Text += respuestas[i].Descripcion;
                if (respuestas[i].Correcta) txtNumeroCorrecta.Text = (i + 1).ToString();
            }
        }

        protected void gvPreguntas_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(gvPreguntas.DataKeys[e.RowIndex].Values["IdPregunta"]);
                int resultado = LogicaCatalogos.EliminarPregunta(id);
                if (resultado == -1)
                {
                    lblMensaje.Text = "No se puede eliminar una pregunta que ya forma parte de un intento.";
                    return;
                }
                lblMensaje.Text = "Pregunta eliminada.";
                CargarPreguntas();
            }
            catch (Exception)
            {
                lblMensaje.Text = "No se pudo eliminar la pregunta.";
            }
        }
    }
}
