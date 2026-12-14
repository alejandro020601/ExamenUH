using Banco.CapaDatos.Entidades;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;

namespace Banco.CapaLogica
{
    // Contiene las operaciones necesarias para realizar y calificar un examen.
    public class LogicaExamen
    {
        public static int ObtenerIntentoActivo(int idUsuario)
        {
            int idIntento = 0;
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Intento_Activo", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@IdUsuario", idUsuario));
                using (SqlDataReader lector = comando.ExecuteReader())
                {
                    if (lector.Read() && lector["IdIntento"] != DBNull.Value)
                    {
                        idIntento = Convert.ToInt32(lector["IdIntento"]);
                    }
                }
            }
            return idIntento;
        }

        public static int IniciarIntento(int idUsuario, int cantidadPreguntas)
        {
            List<Pregunta> disponibles = LogicaCatalogos.ListarPreguntasParaExamen();
            List<Pregunta> seleccionadas = new List<Pregunta>();
            int idIntento = 0;
            int i;

            if (disponibles.Count < cantidadPreguntas)
            {
                return 0;
            }

            Random azar = new Random();
            for (i = 0; i < cantidadPreguntas; i++)
            {
                int posicion = azar.Next(disponibles.Count);
                seleccionadas.Add(disponibles[posicion]);
                disponibles.RemoveAt(posicion);
            }

            int variante = azar.Next(1000, 9999);
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Intento_Iniciar", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@IdUsuario", idUsuario));
                comando.Parameters.Add(new SqlParameter("@CantidadPreguntas", cantidadPreguntas));
                comando.Parameters.Add(new SqlParameter("@Variante", variante.ToString()));

                using (SqlDataReader lector = comando.ExecuteReader())
                {
                    if (lector.Read())
                    {
                        idIntento = Convert.ToInt32(lector[0]);
                    }
                }
            }

            for (i = 0; i < seleccionadas.Count; i++)
            {
                AgregarPreguntaAlIntento(idIntento, seleccionadas[i], i + 1);
            }

            return idIntento;
        }

        private static void AgregarPreguntaAlIntento(int idIntento, Pregunta pregunta, int orden)
        {
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Intento_AgregarPregunta", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@IdIntento", idIntento));
                comando.Parameters.Add(new SqlParameter("@IdPregunta", pregunta.IdPregunta));
                comando.Parameters.Add(new SqlParameter("@DescripcionPregunta", pregunta.Descripcion));
                comando.Parameters.Add(new SqlParameter("@Orden", orden));
                comando.Parameters.Add(new SqlParameter("@TextoRespuestaCorrecta", pregunta.TextoRespuestaCorrecta));
                comando.ExecuteNonQuery();
            }
        }

        public static List<PreguntaExamen> ObtenerPreguntas(int idIntento, int idUsuario)
        {
            List<PreguntaExamen> lista = new List<PreguntaExamen>();
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Intento_Preguntas", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@IdIntento", idIntento));
                comando.Parameters.Add(new SqlParameter("@IdUsuario", idUsuario));
                using (SqlDataReader lector = comando.ExecuteReader())
                {
                    while (lector.Read())
                    {
                        PreguntaExamen pregunta = new PreguntaExamen();
                        pregunta.IdPregunta = Convert.ToInt32(lector["IdPregunta"]);
                        pregunta.Descripcion = lector["DescripcionPregunta"].ToString();
                        pregunta.Orden = Convert.ToInt32(lector["Orden"]);
                        if (lector["IdRespuestaSeleccionada"] != DBNull.Value)
                        {
                            pregunta.IdRespuestaSeleccionada = Convert.ToInt32(lector["IdRespuestaSeleccionada"]);
                        }
                        else
                        {
                            pregunta.IdRespuestaSeleccionada = 0;
                        }
                        pregunta.RespuestaSeleccionada = lector["RespuestaSeleccionada"].ToString();
                        pregunta.TextoRespuestaCorrecta = lector["TextoRespuestaCorrecta"].ToString();
                        if (lector["EsCorrecta"] != DBNull.Value)
                        {
                            pregunta.EsCorrecta = Convert.ToBoolean(lector["EsCorrecta"]);
                        }
                        lista.Add(pregunta);
                    }
                }
            }
            return lista;
        }

        public static List<Respuesta> ObtenerRespuestas(int idIntento, int idUsuario, int idPregunta)
        {
            List<Respuesta> lista = new List<Respuesta>();
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Respuestas_Examen", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@IdIntento", idIntento));
                comando.Parameters.Add(new SqlParameter("@IdUsuario", idUsuario));
                comando.Parameters.Add(new SqlParameter("@IdPregunta", idPregunta));
                using (SqlDataReader lector = comando.ExecuteReader())
                {
                    while (lector.Read())
                    {
                        Respuesta respuesta = new Respuesta();
                        respuesta.IdRespuesta = Convert.ToInt32(lector["IdRespuesta"]);
                        respuesta.IdPregunta = idPregunta;
                        respuesta.Descripcion = lector["Descripcion"].ToString();
                        respuesta.Correcta = false;
                        lista.Add(respuesta);
                    }
                }
            }
            return lista;
        }

        public static void GuardarRespuesta(int idIntento, int idPregunta, int idRespuesta)
        {
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Intento_GuardarRespuesta", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@IdIntento", idIntento));
                comando.Parameters.Add(new SqlParameter("@IdPregunta", idPregunta));
                comando.Parameters.Add(new SqlParameter("@IdRespuesta", idRespuesta));
                comando.ExecuteNonQuery();
            }
        }

        public static float FinalizarIntento(int idIntento, int idUsuario)
        {
            List<PreguntaExamen> preguntas = ObtenerPreguntas(idIntento, idUsuario);
            int correctas = 0;
            int i;

            for (i = 0; i < preguntas.Count; i++)
            {
                if (preguntas[i].IdRespuestaSeleccionada == 0)
                {
                    return -1;
                }
                if (preguntas[i].EsCorrecta)
                {
                    correctas++;
                }
            }

            if (preguntas.Count == 0)
            {
                return -1;
            }

            float nota = ((float)correctas / preguntas.Count) * 100;
            bool aprobado = nota >= 70;

            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Intento_Finalizar", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@IdIntento", idIntento));
                comando.Parameters.Add(new SqlParameter("@IdUsuario", idUsuario));
                comando.Parameters.Add(new SqlParameter("@Nota", nota));
                comando.Parameters.Add(new SqlParameter("@Aprobado", aprobado));
                comando.ExecuteNonQuery();
            }

            return nota;
        }

        public static Intento ObtenerResultado(int idIntento, int idUsuario, bool esAdministrador)
        {
            Intento intento = null;
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Intento_ObtenerResultado", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@IdIntento", idIntento));
                comando.Parameters.Add(new SqlParameter("@IdUsuario", idUsuario));
                comando.Parameters.Add(new SqlParameter("@EsAdministrador", esAdministrador));

                using (SqlDataReader lector = comando.ExecuteReader())
                {
                    if (lector.Read())
                    {
                        intento = new Intento();
                        intento.IdIntento = Convert.ToInt32(lector["IdIntento"]);
                        intento.IdUsuario = Convert.ToInt32(lector["IdUsuario"]);
                        intento.Nombre = lector["Nombre"].ToString();
                        intento.FechaInicio = Convert.ToDateTime(lector["FechaInicio"]);
                        intento.Nota = Convert.ToSingle(lector["Nota"]);
                        intento.Aprobado = Convert.ToBoolean(lector["Aprobado"]);
                        intento.Variante = lector["Variante"].ToString();
                        intento.CantidadPreguntas = Convert.ToInt32(lector["CantidadPreguntas"]);
                        intento.Finalizado = true;
                    }
                }
            }
            return intento;
        }

        public static List<PreguntaExamen> ObtenerDetalleResultado(int idIntento, int idUsuario, bool esAdministrador)
        {
            List<PreguntaExamen> lista = new List<PreguntaExamen>();
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Intento_DetalleResultado", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@IdIntento", idIntento));
                comando.Parameters.Add(new SqlParameter("@IdUsuario", idUsuario));
                comando.Parameters.Add(new SqlParameter("@EsAdministrador", esAdministrador));
                using (SqlDataReader lector = comando.ExecuteReader())
                {
                    while (lector.Read())
                    {
                        PreguntaExamen pregunta = new PreguntaExamen();
                        pregunta.Orden = Convert.ToInt32(lector["Orden"]);
                        pregunta.Descripcion = lector["DescripcionPregunta"].ToString();
                        pregunta.RespuestaSeleccionada = lector["RespuestaSeleccionada"].ToString();
                        pregunta.TextoRespuestaCorrecta = lector["TextoRespuestaCorrecta"].ToString();
                        pregunta.EsCorrecta = Convert.ToBoolean(lector["EsCorrecta"]);
                        if (pregunta.EsCorrecta)
                        {
                            pregunta.Resultado = "Correcta";
                        }
                        else
                        {
                            pregunta.Resultado = "Incorrecta";
                        }
                        lista.Add(pregunta);
                    }
                }
            }
            return lista;
        }

        public static List<Intento> ObtenerHistorial(int idUsuario, bool esAdministrador)
        {
            List<Intento> lista = new List<Intento>();
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Intentos_Historial", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@IdUsuario", idUsuario));
                comando.Parameters.Add(new SqlParameter("@EsAdministrador", esAdministrador));
                using (SqlDataReader lector = comando.ExecuteReader())
                {
                    while (lector.Read())
                    {
                        Intento intento = new Intento();
                        intento.IdIntento = Convert.ToInt32(lector["IdIntento"]);
                        intento.IdUsuario = Convert.ToInt32(lector["IdUsuario"]);
                        intento.Nombre = lector["Nombre"].ToString();
                        intento.FechaInicio = Convert.ToDateTime(lector["FechaInicio"]);
                        intento.Nota = Convert.ToSingle(lector["Nota"]);
                        intento.Aprobado = Convert.ToBoolean(lector["Aprobado"]);
                        intento.Variante = lector["Variante"].ToString();
                        intento.CantidadPreguntas = Convert.ToInt32(lector["CantidadPreguntas"]);
                        intento.Finalizado = true;
                        if (intento.Aprobado)
                        {
                            intento.Estado = "Aprobado";
                        }
                        else
                        {
                            intento.Estado = "Reprobado";
                        }
                        lista.Add(intento);
                    }
                }
            }
            return lista;
        }
    }
}
