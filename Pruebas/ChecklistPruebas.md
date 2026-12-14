# Lista de pruebas manuales - Plataforma Banco Examen

Marque cada casilla despues de ejecutar la prueba en Visual Studio e inspeccionar el resultado en SQL Server.

## A. Instalacion y base de datos
- [ ] Ejecutar `Database/ExamenDB.sql` en una instancia limpia.
- [ ] Confirmar que existan 20 preguntas y 80 respuestas iniciales.
- [ ] Confirmar que existan los roles Administrador (ID 1) y Estudiante (ID 2).
- [ ] Ajustar `Banco/Web.config` y comprobar que la aplicacion conecta con `ExamenDB`.
- [ ] Abrir la solucion y compilar sin errores.

## B. Login, sesion y permisos
- [ ] Iniciar sesion con `admin@examen.local` / `Admin123!`.
- [ ] Confirmar que la MasterPage muestre el nombre del usuario y la navegacion administrativa.
- [ ] Iniciar sesion con `alumno@examen.local` / `Alumno123!`.
- [ ] Confirmar que el estudiante no vea el enlace de administracion.
- [ ] Pegar directamente la URL de `Admin/Roles.aspx` estando como estudiante; confirmar que se rechace el acceso.
- [ ] Probar correo inexistente y clave incorrecta; confirmar mensaje generico.
- [ ] Cerrar sesion y confirmar que una pagina interna redirija al login.

## C. CRUD de catalogos
- [ ] Crear, editar y eliminar un rol de prueba que no este asignado.
- [ ] Confirmar que no se pueda eliminar un rol asignado a usuarios.
- [ ] Crear, editar y eliminar un tipo de persona sin relaciones.
- [ ] Confirmar que no se pueda eliminar un tipo vinculado a personas.
- [ ] Crear y editar una persona; confirmar que el tipo se guarde correctamente.
- [ ] Confirmar que no se pueda eliminar una persona vinculada a un usuario.
- [ ] Crear un usuario nuevo con rol y persona existentes.
- [ ] Confirmar que un correo repetido sea rechazado.
- [ ] Editar un usuario escribiendo una nueva contrasena; confirmar que pueda iniciar sesion con esa nueva clave.
- [ ] Confirmar que un usuario inactivo no pueda iniciar sesion.

## D. Banco de preguntas
- [ ] Crear una pregunta con dos opciones y marcar una correcta.
- [ ] Crear otra pregunta con tres o cuatro opciones.
- [ ] Intentar guardar sin enunciado, con menos de dos opciones o sin correcta; confirmar validacion.
- [ ] Editar una pregunta y comprobar que sus opciones anteriores se sustituyan correctamente.
- [ ] Confirmar que una pregunta que ya forma parte de un intento no se pueda editar.
- [ ] Confirmar que una pregunta que ya forma parte de un intento no se pueda eliminar.

## E. Motor del examen y calificacion
- [ ] Iniciar sesion como estudiante y comenzar un examen.
- [ ] Confirmar que se asignen 10 preguntas de las 20 y que se genere una variante.
- [ ] Responder una pregunta, avanzar y regresar; confirmar que la seleccion permanezca.
- [ ] Comprobar que las opciones se muestren segun los registros de la pregunta, sin asumir cuatro opciones.
- [ ] Intentar finalizar con preguntas pendientes; confirmar que no finalice.
- [ ] Responder todas las preguntas y finalizar.
- [ ] Confirmar nota de 0 a 100 y estado aprobado desde 70.
- [ ] Actualizar la pagina de resultado; confirmar que la nota no cambie ni se vuelva a sumar.
- [ ] Confirmar que el detalle muestre pregunta, respuesta elegida y respuesta correcta.

## F. Historial y sesiones simultaneas
- [ ] Confirmar que el estudiante vea solo sus intentos finalizados.
- [ ] Confirmar que el administrador vea los intentos finalizados de todos los usuarios.
- [ ] Abrir dos navegadores o perfiles diferentes con dos estudiantes distintos.
- [ ] Iniciar un examen en cada navegador y responder de forma diferente.
- [ ] Confirmar que el IdIntento y las respuestas de cada usuario sean independientes.
- [ ] Cerrar sesion en una ventana y confirmar que la otra no pierda su sesion.

## G. Interfaz y cierre
- [ ] Probar el login en una ventana de escritorio.
- [ ] Probar en un ancho movil (aprox. 375-430 px) y revisar que no aparezca desplazamiento horizontal general.
- [ ] Comprobar que tablas largas se puedan desplazar horizontalmente sin romper la pagina.
- [ ] Confirmar que los estilos provengan de `Content/estilos.css`.
- [ ] Revisar mensajes de error, campos vacios, botones Limpiar y navegacion.
- [ ] Eliminar los registros de prueba y volver a ejecutar el recorrido completo.

## Observaciones de ejecucion

Fecha: ____________________    Equipo/instancia SQL Server: ____________________

Errores encontrados y correcciones: _____________________________________________

_______________________________________________________________________________

Responsable de la prueba: ____________________


## Prueba adicional: cantidad variable de opciones

- [ ] En el CRUD de Preguntas, escribir una respuesta por línea y crear una pregunta con cinco opciones.
- [ ] Indicar el número 5 como respuesta correcta.
- [ ] Iniciar un examen y confirmar que aparecen las cinco opciones.
- [ ] Seleccionar una opción, avanzar, regresar y confirmar que sigue marcada.
- [ ] Finalizar el examen y comprobar que la calificación identifica correctamente la respuesta.
