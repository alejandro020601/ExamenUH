namespace Banco.CapaDatos.Entidades
{
    // Representa un rol de la tabla Roles.
    public class Rol
    {
        public int IdRol { get; set; }
        public string Descripcion { get; set; }

        public Rol() { }

        public Rol(int idRol, string descripcion)
        {
            IdRol = idRol;
            Descripcion = descripcion;
        }
    }
}
