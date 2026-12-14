namespace Banco.CapaDatos.Entidades
{
    // Representa una pregunta de la prueba.
    public class Pregunta
    {
        public int IdPregunta { get; set; }
        public string Descripcion { get; set; }
        public bool Activa { get; set; }
        public int IdRespuestaCorrecta { get; set; }
        public string TextoRespuestaCorrecta { get; set; }

        public Pregunta() { }

        public Pregunta(int idPregunta, string descripcion, bool activa)
        {
            IdPregunta = idPregunta;
            Descripcion = descripcion;
            Activa = activa;
        }
    }
}
