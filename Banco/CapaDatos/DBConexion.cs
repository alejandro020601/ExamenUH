using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Banco.CapaDatos
{
    public class DBConexion
    {
        public static SqlConnection ObtenerConexion()
        {
            ConnectionStringSettings configuracion = ConfigurationManager.ConnectionStrings["ConexionDB"];
            if (configuracion == null)
            {
                throw new InvalidOperationException("No se encontro la cadena de conexion 'conexion' en Web.config.");
            }

            SqlConnection conexion = new SqlConnection(configuracion.ConnectionString);
            conexion.Open();
            return conexion;
        }
    }
}