using System;
using System.Web.UI;

namespace Banco.CapaPresentacion
{

    public class SeguridadPagina
    {
        public static bool ValidarAdministrador(Page pagina)
        {
            if (pagina.Session["IdUsuario"] == null)
            {
                pagina.Response.Redirect("~/CapaPresentacion/Login.aspx");
                return false;
            }

            if (pagina.Session["IdRol"] == null || Convert.ToInt32(pagina.Session["IdRol"]) != 1)
            {
                pagina.Response.Redirect("~/CapaPresentacion/Inicio.aspx");
                return false;
            }

            return true;
        }
    }
}
