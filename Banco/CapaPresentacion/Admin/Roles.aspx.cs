using Banco.CapaLogica;
using Banco.CapaPresentacion;
using System;
using System.Data.SqlClient;

namespace Banco.CapaPresentacion.Admin
{
    public partial class Roles : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!SeguridadPagina.ValidarAdministrador(this)) return;
            if (!IsPostBack) CargarRoles();
        }

        private void CargarRoles()
        {
            gvRoles.DataSource = LogicaCatalogos.ListarRoles();
            gvRoles.DataBind();
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(hfIdRol.Value);
                if (String.IsNullOrEmpty(txtDescripcion.Text))
                {
                    lblMensaje.Text = "Escriba la descripcion del rol.";
                    return;
                }

                if (id == 0)
                {
                    LogicaCatalogos.AgregarRol(txtDescripcion.Text);
                }
                else
                {
                    LogicaCatalogos.ActualizarRol(id, txtDescripcion.Text);
                }

                lblMensaje.Text = "Rol guardado correctamente.";
                Limpiar();
                CargarRoles();
            }
            catch (Exception)
            {
                lblMensaje.Text = "No se pudo guardar el rol.";
            }
        }

        protected void btnLimpiar_Click(object sender, EventArgs e)
        {
            Limpiar();
        }

        private void Limpiar()
        {
            hfIdRol.Value = "0";
            txtDescripcion.Text = "";
            gvRoles.SelectedIndex = -1;
        }

        protected void gvRoles_SelectedIndexChanged(object sender, EventArgs e)
        {
            hfIdRol.Value = gvRoles.SelectedDataKey.Value.ToString();
            txtDescripcion.Text = gvRoles.SelectedRow.Cells[1].Text;
        }

        protected void gvRoles_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(gvRoles.DataKeys[e.RowIndex].Value);
                LogicaCatalogos.EliminarRol(id);
                lblMensaje.Text = "Rol eliminado.";
                CargarRoles();
            }
            catch (SqlException)
            {
                lblMensaje.Text = "No se puede eliminar un rol que esta asignado a usuarios.";
            }
        }
    }
}
