namespace Banco.CapaDatos.Entidades
{
    // Representa una persona registrada en la plataforma.
    public class Persona
    {
        public int IdPersona { get; set; }
        public string Nombre { get; set; }
        public int IdTipo { get; set; }
        public string Tipo { get; set; }

        public Persona() { }

        public Persona(int idPersona, string nombre, int idTipo, string tipo)
        {
            IdPersona = idPersona;
            Nombre = nombre;
            IdTipo = idTipo;
            Tipo = tipo;
        }
    }
}
