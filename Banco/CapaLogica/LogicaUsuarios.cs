using Banco.CapaDatos.Entidades;
using System;
using System.Data;
using System.Data.SqlClient;

namespace Banco.CapaLogica
{
    // Comprueba los datos que se escriben en el formulario de inicio de sesion.
    public class LogicaUsuarios
    {
        public static UsuarioSesion Autenticar(string correo, string clave)
        {
            UsuarioSesion usuario = null;

            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Usuarios_ValidarLogin", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@Correo", correo));

                using (SqlDataReader lector = comando.ExecuteReader())
                {
                    if (lector.Read())
                    {
                        string hashGuardado = lector["ClaveHash"].ToString();
                        if (PasswordHelper.Verificar(clave, hashGuardado))
                        {
                            usuario = new UsuarioSesion();
                            usuario.IdUsuario = Convert.ToInt32(lector["IdUsuario"]);
                            usuario.IdRol = Convert.ToInt32(lector["IdRol"]);
                            usuario.Correo = lector["Correo"].ToString();
                            usuario.Nombre = lector["Nombre"].ToString();
                            usuario.Rol = lector["Rol"].ToString();
                        }
                    }
                }
            }

            return usuario;
        }
    }
}
