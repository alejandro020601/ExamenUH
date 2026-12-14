using Banco.CapaDatos.Entidades;
using Banco.CapaLogica;
using System;

namespace Banco.CapaPresentacion
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && Session["IdUsuario"] != null)
            {
                Response.Redirect("~/CapaPresentacion/Inicio.aspx");
            }
        }

        protected void btnIngresar_Click(object sender, EventArgs e)
        {
            try
            {
                UsuarioSesion usuario = LogicaUsuarios.Autenticar(txtCorreo.Text, txtClave.Text);
                if (usuario == null)
                {
                    lblMensaje.Text = "Correo o contrasena incorrectos.";
                    return;
                }

                Session["IdUsuario"] = usuario.IdUsuario;
                Session["IdRol"] = usuario.IdRol;
                Session["Correo"] = usuario.Correo;
                Session["Nombre"] = usuario.Nombre;
                Session["Rol"] = usuario.Rol;
                Session["IndicePregunta"] = 0;
                Response.Redirect("~/CapaPresentacion/Inicio.aspx");
            }
            catch (Exception)
            {
                lblMensaje.Text = "No fue posible iniciar sesion. Revise la conexion e intente de nuevo.";
            }
        }
    }
}
