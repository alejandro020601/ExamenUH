namespace Banco.CapaDatos.Entidades
{
    // Representa una opcion de respuesta de una pregunta.
    public class Respuesta
    {
        public int IdRespuesta { get; set; }
        public int IdPregunta { get; set; }
        public string Descripcion { get; set; }
        public bool Correcta { get; set; }

        public Respuesta() { }

        public Respuesta(int idRespuesta, int idPregunta, string descripcion, bool correcta)
        {
            IdRespuesta = idRespuesta;
            IdPregunta = idPregunta;
            Descripcion = descripcion;
            Correcta = correcta;
        }
    }
}
