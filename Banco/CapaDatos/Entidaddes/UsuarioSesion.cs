namespace Banco.CapaDatos.Entidades
{
    public class UsuarioSesion
    {
        public int IdUsuario { get; set; }
        public int IdRol { get; set; }
        public string Correo { get; set; }
        public string Nombre { get; set; }
        public string Rol { get; set; }
        public string ClaveHash { get; set; }
        public int IdPersona { get; set; }
        public bool Activo { get; set; }

        public UsuarioSesion() { }
    }
}