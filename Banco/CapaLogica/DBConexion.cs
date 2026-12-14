using System.Configuration;
using System.Data.SqlClient;

namespace Banco.CapaLogica
{
    // Abre la conexion indicada en Web.config.
    public class DBConexion
    {
        public static SqlConnection ObtenerConexion()
        {
            string cadena = ConfigurationManager.ConnectionStrings["conexion"].ConnectionString;
            SqlConnection conexion = new SqlConnection(cadena);
            conexion.Open();
            return conexion;
        }
    }
}
