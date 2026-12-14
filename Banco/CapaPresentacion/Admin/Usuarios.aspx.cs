using Banco.CapaLogica;
using Banco.CapaPresentacion;
using System;
using System.Data.SqlClient;

namespace Banco.CapaPresentacion.Admin
{
    public partial class Usuarios : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!SeguridadPagina.ValidarAdministrador(this)) return;
            if (!IsPostBack)
            {
                CargarCombos();
                CargarUsuarios();
            }
        }

        private void CargarCombos()
        {
            ddlPersona.DataSource = LogicaCatalogos.ListarPersonas();
            ddlPersona.DataTextField = "Nombre";
            ddlPersona.DataValueField = "IdPersona";
            ddlPersona.DataBind();

            ddlRol.DataSource = LogicaCatalogos.ListarRoles();
            ddlRol.DataTextField = "Descripcion";
            ddlRol.DataValueField = "IdRol";
            ddlRol.DataBind();
        }

        private void CargarUsuarios()
        {
            gvUsuarios.DataSource = LogicaCatalogos.ListarUsuarios();
            gvUsuarios.DataBind();
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            try
            {
                if (ddlPersona.Items.Count == 0 || ddlRol.Items.Count == 0)
                {
                    lblMensaje.Text = "Registre primero una persona y un rol.";
                    return;
                }
                if (String.IsNullOrEmpty(txtCorreo.Text) || String.IsNullOrEmpty(txtClave.Text))
                {
                    lblMensaje.Text = "Escriba el correo y la contrasena.";
                    return;
                }

                int id = Convert.ToInt32(hfIdUsuario.Value);
                int idRol = Convert.ToInt32(ddlRol.SelectedValue);
                int idPersona = Convert.ToInt32(ddlPersona.SelectedValue);
                if (id == 0)
                {
                    LogicaCatalogos.AgregarUsuario(txtCorreo.Text, txtClave.Text, idRol, idPersona, chkActivo.Checked);
                }
                else
                {
                    LogicaCatalogos.ActualizarUsuario(id, txtCorreo.Text, txtClave.Text, idRol, idPersona, chkActivo.Checked);
                }

                lblMensaje.Text = "Usuario guardado correctamente.";
                Limpiar();
                CargarUsuarios();
            }
            catch (SqlException)
            {
                lblMensaje.Text = "No se pudo guardar. Revise que el correo no este repetido y que los datos existan.";
            }
            catch (Exception)
            {
                lblMensaje.Text = "No se pudo guardar el usuario.";
            }
        }

        protected void btnLimpiar_Click(object sender, EventArgs e)
        {
            Limpiar();
        }

        private void Limpiar()
        {
            hfIdUsuario.Value = "0";
            txtCorreo.Text = "";
            txtClave.Text = "";
            chkActivo.Checked = true;
            gvUsuarios.SelectedIndex = -1;
        }

        protected void gvUsuarios_SelectedIndexChanged(object sender, EventArgs e)
        {
            System.Web.UI.WebControls.GridViewRow fila = gvUsuarios.SelectedRow;
            hfIdUsuario.Value = gvUsuarios.SelectedDataKey.Values["IdUsuario"].ToString();
            txtCorreo.Text = fila.Cells[1].Text;
            ddlRol.SelectedValue = gvUsuarios.SelectedDataKey.Values["IdRol"].ToString();
            ddlPersona.SelectedValue = gvUsuarios.SelectedDataKey.Values["IdPersona"].ToString();
            chkActivo.Checked = Convert.ToBoolean(gvUsuarios.SelectedDataKey.Values["Activo"]);
            txtClave.Text = "";
            lblMensaje.Text = "Escriba una contrasena nueva para guardar los cambios.";
        }

        protected void gvUsuarios_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(gvUsuarios.DataKeys[e.RowIndex].Values["IdUsuario"]);
                LogicaCatalogos.EliminarUsuario(id);
                lblMensaje.Text = "Usuario eliminado.";
                CargarUsuarios();
            }
            catch (SqlException)
            {
                lblMensaje.Text = "No se puede eliminar un usuario que tiene intentos registrados.";
            }
        }
    }
}
