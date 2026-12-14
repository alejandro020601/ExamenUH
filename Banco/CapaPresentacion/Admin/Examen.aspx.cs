using Banco.CapaDatos.Entidades;
using Banco.CapaLogica;
using System;
using System.Collections.Generic;
using System.Web.UI.WebControls;

namespace Banco.CapaPresentacion
{
    public partial class Examen : System.Web.UI.Page
    {
        private int IdUsuario
        {
            get { return Convert.ToInt32(Session["IdUsuario"]); }
        }

        private int IdIntento
        {
            get { return Convert.ToInt32(Session["IdIntento"]); }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["IdUsuario"] == null)
            {
                Response.Redirect("~/CapaPresentacion/Login.aspx");
                return;
            }

            if (Session["IdIntento"] == null)
            {
                int intento = LogicaExamen.ObtenerIntentoActivo(IdUsuario);
                if (intento == 0)
                {
                    Response.Redirect("~/CapaPresentacion/Inicio.aspx");
                    return;
                }
                Session["IdIntento"] = intento;
            }

            if (!IsPostBack)
            {
                if (Session["IndicePregunta"] == null) Session["IndicePregunta"] = 0;
                CargarPregunta();
            }
        }

        private void CargarPregunta()
        {
            List<PreguntaExamen> preguntas = LogicaExamen.ObtenerPreguntas(IdIntento, IdUsuario);
            if (preguntas.Count == 0)
            {
                lblMensaje.Text = "No se encontraron preguntas para este intento.";
                btnSiguiente.Enabled = false;
                return;
            }

            int indice = Convert.ToInt32(Session["IndicePregunta"]);
            if (indice < 0) indice = 0;
            if (indice >= preguntas.Count) indice = preguntas.Count - 1;
            Session["IndicePregunta"] = indice;

            PreguntaExamen pregunta = preguntas[indice];
            lblProgreso.Text = "Pregunta " + (indice + 1) + " de " + preguntas.Count;
            lblPregunta.Text = pregunta.Descripcion;

            List<Respuesta> respuestas = LogicaExamen.ObtenerRespuestas(IdIntento, IdUsuario, pregunta.IdPregunta);
            rblRespuestas.Items.Clear();

            int i;
            for (i = 0; i < respuestas.Count; i++)
            {
                ListItem opcion = new ListItem(respuestas[i].Descripcion, respuestas[i].IdRespuesta.ToString());
                rblRespuestas.Items.Add(opcion);
                if (pregunta.IdRespuestaSeleccionada == respuestas[i].IdRespuesta)
                {
                    rblRespuestas.SelectedValue = respuestas[i].IdRespuesta.ToString();
                }
            }

            btnAnterior.Enabled = indice > 0;
            if (indice == preguntas.Count - 1)
            {
                btnSiguiente.Text = "Finalizar examen";
            }
            else
            {
                btnSiguiente.Text = "Siguiente";
            }
            lblMensaje.Text = "";
        }

        private void GuardarRespuestaActual()
        {
            List<PreguntaExamen> preguntas = LogicaExamen.ObtenerPreguntas(IdIntento, IdUsuario);
            int indice = Convert.ToInt32(Session["IndicePregunta"]);
            if (indice >= 0 && indice < preguntas.Count)
            {
                if (rblRespuestas.SelectedValue != "")
                {
                    int idRespuesta = Convert.ToInt32(rblRespuestas.SelectedValue);
                    LogicaExamen.GuardarRespuesta(IdIntento, preguntas[indice].IdPregunta, idRespuesta);
                }
            }
        }

        protected void btnAnterior_Click(object sender, EventArgs e)
        {
            try
            {
                GuardarRespuestaActual();
                int indice = Convert.ToInt32(Session["IndicePregunta"]);
                //if (indice > 0) Session["IndicePregunta"] = indice - 1;
                CargarPregunta();
            }
            catch (Exception)
            {
                lblMensaje.Text = "No fue posible guardar la respuesta.";
            }
        }

        protected void btnSiguiente_Click(object sender, EventArgs e)
        {
            try
            {
                GuardarRespuestaActual();
                List<PreguntaExamen> preguntas = LogicaExamen.ObtenerPreguntas(IdIntento, IdUsuario);
                int indice = Convert.ToInt32(Session["IndicePregunta"]);

                if (indice < preguntas.Count - 1)
                {
                    Session["IndicePregunta"] = indice + 1;
                    CargarPregunta();
                }
                else
                {
                    float nota = LogicaExamen.FinalizarIntento(IdIntento, IdUsuario);
                    if (nota < 0)
                    {
                        lblMensaje.Text = "Debe responder todas las preguntas antes de finalizar.";
                        return;
                    }

                    int intentoFinalizado = IdIntento;
                    Session.Remove("IdIntento");
                    Session.Remove("IndicePregunta");
                    Response.Redirect("~/CapaPresentacion/Resultado.aspx?id=" + intentoFinalizado);
                }
            }
            catch (Exception)
            {
                lblMensaje.Text = "No fue posible finalizar el examen.";
            }
        }
    }
}
