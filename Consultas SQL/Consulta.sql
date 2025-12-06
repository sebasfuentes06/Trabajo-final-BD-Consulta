1. -- Elabore una consulta que permita contar el número total de usuarios registrados en la plataforma. Utilice la función COUNT.

SELECT
	count(*) usuario
FROM usuario


2. --Realice una consulta que muestre el nombre de la comuna y la cantidad de barrios asociados a cada una. Debe utilizar GROUP BY para agrupar por comuna y COUNT para contar los barrios.

SELECT 
    comuna.COMUNA AS comuna,
    COUNT(*) AS TotalComuna
FROM comuna_barrio AS comuna
GROUP BY comuna.COMUNA;


3. --Seleccione el nombre y el estudio desarrollador de todos los juegos. Renombre las columnas en el resultado como "Título del Juego" y "Empresa Desarrolladora" utilizando AS.

SELECT
	juego.nombre as NombreJuego,
    juego.estudio_dev as Desarrolador
FROM 
	juego
    


4. --Muestre el nombre completo del usuario (Primer Nombre y Primer Apellido) junto con el nombre del barrio en el que reside. Realice la unión entre las tablas USUARIO y COMUNA_BARRIO utilizando la cláusula WHERE (sin usar JOIN).


SELECT
	usuario.primer_nombre as Nombre,
    usuario.primer_apellido as Apellido,
    comuna_barrio.barrio
FROM 
	usuario, comuna_barrio
WHERE
	usuario.COMUNA_BARRIO_id = comuna_barrio.id


5. --Genere una consulta que indique cuántos juegos hay registrados para cada plataforma (identificada por su PLATAFORMA_id). Utilice GROUP BY y COUNT.

SELECT
	COUNT(juego.nombre) AS TotalJuegos,
    plataforma.nombre
FROM 
	juego, plataforma
GROUP BY plataforma.nombre


6. --Liste el nombre de los equipos y sus horas de entrenamiento. Asigne el alias "Squad" a la columna de nombre y "Tiempo Jugado" a la columna de horas.

SELECT
	equipo_juego.nombre AS Nombre,
    equipo_juego.horas AS TiempoJugado
FROM equipo_juego

7. --Elabore una consulta que muestre el nombre del equipo y el nombre del juego en el que se especializa. Debe unir las tablas EQUIPO_JUEGO y JUEGO igualando sus claves foráneas y primarias en el WHERE.

SELECT
	equipo_juego.nombre,
    juego.nombre
FROM 
	equipo_juego, juego
WHERE
	equipo_juego.JUEGO_id = juego.id


8. --(Opcional: Si desean practicar AVG, sino usar COUNT) Alternativa con COUNT: Cuente cuántos juegos existen por cada "tipo" (ej. Shooter, MOBA, etc.). Muestre el tipo de juego y la cantidad.

SELECT
	juego.tipo,
	COUNT(juego.nombre) as TotalJuegos
   	
FROM
	juego
GROUP BY juego.tipo


9. -- Liste los nombres de los logros/trofeos, los puntos requeridos y el nombre del juego al que pertenecen. Realice la unión entre LOGRO_TROFEO y JUEGO mediante WHERE.

SELECT
	logro_trofeo.nombre AS Logros,
    logro_trofeo.puntos_req AS Puntos,
 	juego.nombre AS Nombre
FROM 
	logro_trofeo, juego
WHERE
	logro_trofeo.JUEGO_id = juego.id


10. --Muestre la fecha de la sesión de entrenamiento y el nombre del árbitro (que es un usuario). Una las tablas SESION_ENTRENAMIENTO y USUARIO usando WHERE. Intente usar alias para las tablas (ej. FROM SESION_ENTRENAMIENTO s, USUARIO u) para simplificar la condición del WHERE.

SELECT
	sesion_entrenamiento.fecha_agenda,
    usuario.primer_nombre
FROM 
	sesion_entrenamiento, usuario
WHERE
	sesion_entrenamiento.arbitro = usuario.id


