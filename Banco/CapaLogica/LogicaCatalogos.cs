using Banco.CapaDatos.Entidades;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;

namespace Banco.CapaLogica
{
    // En esta clase se encuentran las operaciones de los catalogos.
    // Cada metodo llama directamente a un procedimiento almacenado.
    public class LogicaCatalogos
    {
        public static List<Rol> ListarRoles()
        {
            List<Rol> lista = new List<Rol>();
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Roles_Listar", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                using (SqlDataReader lector = comando.ExecuteReader())
                {
                    while (lector.Read())
                    {
                        Rol rol = new Rol();
                        rol.IdRol = Convert.ToInt32(lector["IdRol"]);
                        rol.Descripcion = lector["Descripcion"].ToString();
                        lista.Add(rol);
                    }
                }
            }
            return lista;
        }

        public static int AgregarRol(string descripcion)
        {
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Roles_Ingresar", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@Descripcion", descripcion));
                return comando.ExecuteNonQuery();
            }
        }

        public static int ActualizarRol(int id, string descripcion)
        {
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Roles_Actualizar", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@IdRol", id));
                comando.Parameters.Add(new SqlParameter("@Descripcion", descripcion));
                return comando.ExecuteNonQuery();
            }
        }

        public static int EliminarRol(int id)
        {
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Roles_Borrar", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@IdRol", id));
                return comando.ExecuteNonQuery();
            }
        }

        public static List<Tipo> ListarTipos()
        {
            List<Tipo> lista = new List<Tipo>();
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Tipo_Listar", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                using (SqlDataReader lector = comando.ExecuteReader())
                {
                    while (lector.Read())
                    {
                        Tipo tipo = new Tipo();
                        tipo.IdTipo = Convert.ToInt32(lector["IdTipo"]);
                        tipo.Descripcion = lector["Descripcion"].ToString();
                        lista.Add(tipo);
                    }
                }
            }
            return lista;
        }

        public static int AgregarTipo(string descripcion)
        {
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Tipo_Ingresar", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@Descripcion", descripcion));
                return comando.ExecuteNonQuery();
            }
        }

        public static int ActualizarTipo(int id, string descripcion)
        {
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Tipo_Actualizar", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@IdTipo", id));
                comando.Parameters.Add(new SqlParameter("@Descripcion", descripcion));
                return comando.ExecuteNonQuery();
            }
        }

        public static int EliminarTipo(int id)
        {
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Tipo_Borrar", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@IdTipo", id));
                return comando.ExecuteNonQuery();
            }
        }

        public static List<Persona> ListarPersonas()
        {
            List<Persona> lista = new List<Persona>();
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Personas_Listar", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                using (SqlDataReader lector = comando.ExecuteReader())
                {
                    while (lector.Read())
                    {
                        Persona persona = new Persona();
                        persona.IdPersona = Convert.ToInt32(lector["IdPersona"]);
                        persona.Nombre = lector["Nombre"].ToString();
                        persona.IdTipo = Convert.ToInt32(lector["IdTipo"]);
                        persona.Tipo = lector["Tipo"].ToString();
                        lista.Add(persona);
                    }
                }
            }
            return lista;
        }

        public static int AgregarPersona(string nombre, int idTipo)
        {
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Personas_Ingresar", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@Nombre", nombre));
                comando.Parameters.Add(new SqlParameter("@IdTipo", idTipo));
                return comando.ExecuteNonQuery();
            }
        }

        public static int ActualizarPersona(int id, string nombre, int idTipo)
        {
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Personas_Actualizar", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@IdPersona", id));
                comando.Parameters.Add(new SqlParameter("@Nombre", nombre));
                comando.Parameters.Add(new SqlParameter("@IdTipo", idTipo));
                return comando.ExecuteNonQuery();
            }
        }

        public static int EliminarPersona(int id)
        {
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Personas_Borrar", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@IdPersona", id));
                return comando.ExecuteNonQuery();
            }
        }

        public static List<Usuario> ListarUsuarios()
        {
            List<Usuario> lista = new List<Usuario>();
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Usuarios_Listar", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                using (SqlDataReader lector = comando.ExecuteReader())
                {
                    while (lector.Read())
                    {
                        Usuario usuario = new Usuario();
                        usuario.IdUsuario = Convert.ToInt32(lector["IdUsuario"]);
                        usuario.Correo = lector["Correo"].ToString();
                        usuario.IdRol = Convert.ToInt32(lector["IdRol"]);
                        usuario.Rol = lector["Rol"].ToString();
                        usuario.IdPersona = Convert.ToInt32(lector["IdPersona"]);
                        usuario.Nombre = lector["Nombre"].ToString();
                        usuario.Activo = Convert.ToBoolean(lector["Activo"]);
                        lista.Add(usuario);
                    }
                }
            }
            return lista;
        }

        public static int AgregarUsuario(string correo, string clave, int idRol, int idPersona, bool activo)
        {
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Usuarios_Ingresar", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@Correo", correo));
                comando.Parameters.Add(new SqlParameter("@ClaveHash", PasswordHelper.CrearHash(clave)));
                comando.Parameters.Add(new SqlParameter("@IdRol", idRol));
                comando.Parameters.Add(new SqlParameter("@IdPersona", idPersona));
                comando.Parameters.Add(new SqlParameter("@Activo", activo));
                return comando.ExecuteNonQuery();
            }
        }

        public static int ActualizarUsuario(int id, string correo, string clave, int idRol, int idPersona, bool activo)
        {
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Usuarios_Actualizar", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@IdUsuario", id));
                comando.Parameters.Add(new SqlParameter("@Correo", correo));
                comando.Parameters.Add(new SqlParameter("@ClaveHash", PasswordHelper.CrearHash(clave)));
                comando.Parameters.Add(new SqlParameter("@IdRol", idRol));
                comando.Parameters.Add(new SqlParameter("@IdPersona", idPersona));
                comando.Parameters.Add(new SqlParameter("@Activo", activo));
                return comando.ExecuteNonQuery();
            }
        }

        public static int EliminarUsuario(int id)
        {
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Usuarios_Borrar", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@IdUsuario", id));
                return comando.ExecuteNonQuery();
            }
        }

        public static List<Pregunta> ListarPreguntas()
        {
            List<Pregunta> lista = new List<Pregunta>();
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Preguntas_Listar", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                using (SqlDataReader lector = comando.ExecuteReader())
                {
                    while (lector.Read())
                    {
                        Pregunta pregunta = new Pregunta();
                        pregunta.IdPregunta = Convert.ToInt32(lector["IdPregunta"]);
                        pregunta.Descripcion = lector["Descripcion"].ToString();
                        pregunta.Activa = Convert.ToBoolean(lector["Activa"]);
                        lista.Add(pregunta);
                    }
                }
            }
            return lista;
        }

        public static List<Respuesta> ObtenerRespuestasPregunta(int idPregunta)
        {
            List<Respuesta> lista = new List<Respuesta>();
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Respuestas_PorPregunta", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@IdPregunta", idPregunta));
                using (SqlDataReader lector = comando.ExecuteReader())
                {
                    while (lector.Read())
                    {
                        Respuesta respuesta = new Respuesta();
                        respuesta.IdRespuesta = Convert.ToInt32(lector["IdRespuesta"]);
                        respuesta.IdPregunta = idPregunta;
                        respuesta.Descripcion = lector["Descripcion"].ToString();
                        respuesta.Correcta = Convert.ToBoolean(lector["Correcta"]);
                        lista.Add(respuesta);
                    }
                }
            }
            return lista;
        }

        public static int GuardarPregunta(int idPregunta, string descripcion, List<Respuesta> respuestas, bool activa)
        {
            if (idPregunta != 0 && PreguntaEnUso(idPregunta))
            {
                return -1;
            }

            int idGuardado = idPregunta;

            if (idPregunta == 0)
            {
                using (SqlConnection conexion = DBConexion.ObtenerConexion())
                using (SqlCommand comando = new SqlCommand("sp_Preguntas_Ingresar", conexion))
                {
                    comando.CommandType = CommandType.StoredProcedure;
                    comando.Parameters.Add(new SqlParameter("@Descripcion", descripcion));
                    comando.Parameters.Add(new SqlParameter("@Activa", activa));

                    using (SqlDataReader lector = comando.ExecuteReader())
                    {
                        if (lector.Read())
                        {
                            idGuardado = Convert.ToInt32(lector[0]);
                        }
                    }
                }
            }
            else
            {
                using (SqlConnection conexion = DBConexion.ObtenerConexion())
                using (SqlCommand comando = new SqlCommand("sp_Preguntas_Actualizar", conexion))
                {
                    comando.CommandType = CommandType.StoredProcedure;
                    comando.Parameters.Add(new SqlParameter("@IdPregunta", idPregunta));
                    comando.Parameters.Add(new SqlParameter("@Descripcion", descripcion));
                    comando.Parameters.Add(new SqlParameter("@Activa", activa));
                    comando.ExecuteNonQuery();
                }
            }

            EliminarRespuestasPregunta(idGuardado);
            int i;
            for (i = 0; i < respuestas.Count; i++)
            {
                AgregarRespuesta(idGuardado, respuestas[i].Descripcion, respuestas[i].Correcta);
            }

            return idGuardado;
        }

        public static int EliminarPregunta(int id)
        {
            if (PreguntaEnUso(id))
            {
                return -1;
            }

            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Preguntas_Borrar", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@IdPregunta", id));
                return comando.ExecuteNonQuery();
            }
        }

        private static bool PreguntaEnUso(int idPregunta)
        {
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Preguntas_EnUso", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@IdPregunta", idPregunta));
                using (SqlDataReader lector = comando.ExecuteReader())
                {
                    if (lector.Read()) return true;
                }
            }
            return false;
        }

        private static int EliminarRespuestasPregunta(int idPregunta)
        {
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Respuestas_BorrarPregunta", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@IdPregunta", idPregunta));
                return comando.ExecuteNonQuery();
            }
        }

        private static int AgregarRespuesta(int idPregunta, string descripcion, bool correcta)
        {
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Respuestas_Ingresar", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add(new SqlParameter("@IdPregunta", idPregunta));
                comando.Parameters.Add(new SqlParameter("@Descripcion", descripcion));
                comando.Parameters.Add(new SqlParameter("@Correcta", correcta));
                return comando.ExecuteNonQuery();
            }
        }

        public static List<Pregunta> ListarPreguntasParaExamen()
        {
            List<Pregunta> lista = new List<Pregunta>();
            using (SqlConnection conexion = DBConexion.ObtenerConexion())
            using (SqlCommand comando = new SqlCommand("sp_Preguntas_Activas", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                using (SqlDataReader lector = comando.ExecuteReader())
                {
                    while (lector.Read())
                    {
                        Pregunta pregunta = new Pregunta();
                        pregunta.IdPregunta = Convert.ToInt32(lector["IdPregunta"]);
                        pregunta.Descripcion = lector["Descripcion"].ToString();
                        pregunta.IdRespuestaCorrecta = Convert.ToInt32(lector["IdRespuesta"]);
                        pregunta.TextoRespuestaCorrecta = lector["TextoRespuestaCorrecta"].ToString();
                        lista.Add(pregunta);
                    }
                }
            }
            return lista;
        }
    }
}
