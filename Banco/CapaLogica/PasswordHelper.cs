using System.Security.Cryptography;
using System.Text;

namespace Banco.CapaLogica
{
    public class PasswordHelper
    {
        public static string CrearHash(string clave)
        {
            SHA256 sha = SHA256.Create();
            byte[] datos = Encoding.UTF8.GetBytes(clave);
            byte[] resultado = sha.ComputeHash(datos);
            sha.Close();
            return System.Convert.ToBase64String(resultado);
        }

        public static bool Verificar(string clave, string hashGuardado)
        {
            return CrearHash(clave) == hashGuardado;
        }
    }
}