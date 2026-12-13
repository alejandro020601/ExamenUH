using System;

namespace Banco.CapaDatos.Entidades
{
    // Representa un intento y su resultado.
    public class Intento
    {
        public int IdIntento { get; set; }
        public int IdUsuario { get; set; }
        public string Nombre { get; set; }
        public DateTime FechaInicio { get; set; }
        public DateTime FechaFin { get; set; }
        public float Nota { get; set; }
        public bool Aprobado { get; set; }
        public string Variante { get; set; }
        public int CantidadPreguntas { get; set; }
        public bool Finalizado { get; set; }
        public string Estado { get; set; }

        public Intento() { }
    }
}
