using Banco.CapaLogica;
using Banco.CapaPresentacion;
using System;
using System.Data.SqlClient;

namespace Banco.CapaPresentacion.Admin
{
    public partial class Tipos : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!SeguridadPagina.ValidarAdministrador(this)) return;
            if (!IsPostBack) CargarTipos();
        }

        private void CargarTipos()
        {
            gvTipos.DataSource = LogicaCatalogos.ListarTipos();
            gvTipos.DataBind();
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(hfIdTipo.Value);
                if (String.IsNullOrEmpty(txtDescripcion.Text))
                {
                    lblMensaje.Text = "Escriba la descripcion del tipo.";
                    return;
                }

                if (id == 0)
                {
                    LogicaCatalogos.AgregarTipo(txtDescripcion.Text);
                }
                else
                {
                    LogicaCatalogos.ActualizarTipo(id, txtDescripcion.Text);
                }

                lblMensaje.Text = "Tipo guardado correctamente.";
                Limpiar();
                CargarTipos();
            }
            catch (Exception)
            {
                lblMensaje.Text = "No se pudo guardar el tipo.";
            }
        }

        protected void btnLimpiar_Click(object sender, EventArgs e)
        {
            Limpiar();
        }

        private void Limpiar()
        {
            hfIdTipo.Value = "0";
            txtDescripcion.Text = "";
            gvTipos.SelectedIndex = -1;
        }

        protected void gvTipos_SelectedIndexChanged(object sender, EventArgs e)
        {
            hfIdTipo.Value = gvTipos.SelectedDataKey.Value.ToString();
            txtDescripcion.Text = gvTipos.SelectedRow.Cells[1].Text;
        }

        protected void gvTipos_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(gvTipos.DataKeys[e.RowIndex].Value);
                LogicaCatalogos.EliminarTipo(id);
                lblMensaje.Text = "Tipo eliminado.";
                CargarTipos();
            }
            catch (SqlException)
            {
                lblMensaje.Text = "No se puede eliminar un tipo que esta relacionado con personas.";
            }
        }
    }
}
