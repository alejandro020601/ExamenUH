using Banco.CapaLogica;
using Banco.CapaPresentacion;
using System;
using System.Data.SqlClient;

namespace Banco.CapaPresentacion.Admin
{
    public partial class Personas : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!SeguridadPagina.ValidarAdministrador(this)) return;
            if (!IsPostBack)
            {
                CargarTipos();
                CargarPersonas();
            }
        }

        private void CargarTipos()
        {
            ddlTipo.DataSource = LogicaCatalogos.ListarTipos();
            ddlTipo.DataTextField = "Descripcion";
            ddlTipo.DataValueField = "IdTipo";
            ddlTipo.DataBind();
        }

        private void CargarPersonas()
        {
            gvPersonas.DataSource = LogicaCatalogos.ListarPersonas();
            gvPersonas.DataBind();
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            try
            {
                if (ddlTipo.Items.Count == 0)
                {
                    lblMensaje.Text = "Primero registre un tipo de persona.";
                    return;
                }
                if (String.IsNullOrEmpty(txtNombre.Text))
                {
                    lblMensaje.Text = "Escriba el nombre de la persona.";
                    return;
                }

                int id = Convert.ToInt32(hfIdPersona.Value);
                int idTipo = Convert.ToInt32(ddlTipo.SelectedValue);
                if (id == 0)
                {
                    LogicaCatalogos.AgregarPersona(txtNombre.Text, idTipo);
                }
                else
                {
                    LogicaCatalogos.ActualizarPersona(id, txtNombre.Text, idTipo);
                }

                lblMensaje.Text = "Persona guardada correctamente.";
                Limpiar();
                CargarPersonas();
            }
            catch (Exception)
            {
                lblMensaje.Text = "No se pudo guardar la persona.";
            }
        }

        protected void btnLimpiar_Click(object sender, EventArgs e)
        {
            Limpiar();
        }

        private void Limpiar()
        {
            hfIdPersona.Value = "0";
            txtNombre.Text = "";
            gvPersonas.SelectedIndex = -1;
        }

        protected void gvPersonas_SelectedIndexChanged(object sender, EventArgs e)
        {
            hfIdPersona.Value = gvPersonas.SelectedDataKey.Values["IdPersona"].ToString();
            txtNombre.Text = gvPersonas.SelectedRow.Cells[1].Text;
            ddlTipo.SelectedValue = gvPersonas.SelectedDataKey.Values["IdTipo"].ToString();
        }

        protected void gvPersonas_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(gvPersonas.DataKeys[e.RowIndex].Values["IdPersona"]);
                LogicaCatalogos.EliminarPersona(id);
                lblMensaje.Text = "Persona eliminada.";
                CargarPersonas();
            }
            catch (SqlException)
            {
                lblMensaje.Text = "No se puede eliminar una persona que tiene un usuario relacionado.";
            }
        }
    }
}
