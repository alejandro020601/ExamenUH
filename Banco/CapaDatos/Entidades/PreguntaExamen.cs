namespace Banco.CapaDatos.Entidades
{
    // Representa una pregunta seleccionada para un intento de examen.
    public class PreguntaExamen
    {
        public int IdPregunta { get; set; }
        public string Descripcion { get; set; }
        public int Orden { get; set; }
        public int IdRespuestaSeleccionada { get; set; }
        public string RespuestaSeleccionada { get; set; }
        public string TextoRespuestaCorrecta { get; set; }
        public bool EsCorrecta { get; set; }
        public string Resultado { get; set; }

        public PreguntaExamen() { }
    }
}
