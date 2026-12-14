namespace Banco.CapaDatos.Entidades
{
    // Representa un tipo de persona.
    public class Tipo
    {
        public int IdTipo { get; set; }
        public string Descripcion { get; set; }

        public Tipo() { }

        public Tipo(int idTipo, string descripcion)
        {
            IdTipo = idTipo;
            Descripcion = descripcion;
        }
    }
}
