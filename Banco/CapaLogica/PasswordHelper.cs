using System.Security.Cryptography;
using System.Text;

namespace Banco.CapaLogica
{
    /*Esta clase se mantiene pequena porque las instrucciones del proyecto
    dicen que no hay que guardar las claves en texto plano.*/
    public class PasswordHelper
    {
        public static string CrearHash(string clave)
        {
            SHA256 sha = SHA256.Create();
            byte[] datos = Encoding.UTF8.GetBytes(clave);
            byte[] resultado = sha.ComputeHash(datos);
            sha.Dispose();
            return System.Convert.ToBase64String(resultado);
        }

        public static bool Verificar(string clave, string hashGuardado)
        {
            return CrearHash(clave) == hashGuardado;
        }
    }
}
