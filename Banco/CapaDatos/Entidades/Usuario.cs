namespace Banco.CapaDatos.Entidades
{
    // Representa un usuario para el mantenimiento del catalogo.
    public class Usuario
    {
        public int IdUsuario { get; set; }
        public string Correo { get; set; }
        public int IdRol { get; set; }
        public string Rol { get; set; }
        public int IdPersona { get; set; }
        public string Nombre { get; set; }
        public bool Activo { get; set; }

        public Usuario() { }

        public Usuario(int idUsuario, string correo, int idRol, string rol, int idPersona, string nombre, bool activo)
        {
            IdUsuario = idUsuario;
            Correo = correo;
            IdRol = idRol;
            Rol = rol;
            IdPersona = idPersona;
            Nombre = nombre;
            Activo = activo;
        }
    }
}
