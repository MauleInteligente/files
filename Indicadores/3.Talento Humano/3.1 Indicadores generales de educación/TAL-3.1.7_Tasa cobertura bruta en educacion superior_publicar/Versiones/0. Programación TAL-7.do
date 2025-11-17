********************************************************************
* ABRIR BASE DE DATOS ENCUESTA CASEN 2022
********************************************************************
clear
use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD Original\Base de datos Casen 2022 STATA_18 marzo 2024.dta"

***********************************************************************************************
* COLOCAR ETIQUETAS A LA VARIABLE REGIÓN DE LA BASE DE DATOS
***********************************************************************************************

label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota" 16 "Ñuble"
label values region region_lbl

* VARIABLES RELACIONADAS CON EDUCACIÓN
* e6a_asiste = ¿Cuál es el nivel educacional al que asiste?
* e6a = ¿Cuál es el nivel educacional al que asiste o el más alto al cual asistió?
* educ = Nivel de escolaridad

*##################################################################
/* e6a_asiste --> ¿Cuál es el nivel educacional al que asiste?
2. Sala cuna
3. Jardín Infantil (Medio menor y Medio mayor)
4. Prekínder / Kínder (Transición menor y Transición Mayor)
5. Educación Especial (Diferencial)
7. Educación Básica
9. Educación Media Científico-Humanista
11. Educación Media Técnica Profesional
12. Técnico Nivel Superior (Carreras 1 a 3 años)
13. Profesional (Carreras 4 o más años)
14. Magíster o maestría
15. Doctorado */

***********************************************************************************************
* Tasa cobertura bruta en educacion superior
***********************************************************************************************
set more off
set dp comma
preserve
* Configurar el diseño muestral
svyset [pweight=expr]

* Crea una variable binaria (1 si la persona está matriculada en educación superior, 0 en caso contrario) sin importar la edad
g en_superior = inlist(e6a_asiste, 12, 13, 14, 15)

* Se genera una variable dummy que identifique a las personas en edad teórica de educación superior (18 a 24 años)
g edad_teorica = (edad >= 18 & edad <= 24)

* Se calcula un cociente ponderado entre la población matriculada y la población en edad teórica  de educación superior (18 a 24 años) desagregado por región 
* (Calcula la tasa de cobertura bruta para cada región de Chile.)
svy: ratio en_superior edad_teorica, over(region)
restore 

***********************************************************************************************
**COMPROBACIÓN SIN COMANDO svyset
***********************************************************************************************
preserve
* Se crea una variable binaria (1 si la persona está matriculada en Educación Media, 0 en caso contrario) y tiene entre 14 a 17 años.
g en_superior = inlist(e6a_asiste, 12, 13, 14, 15)

* Se genera una variable dummy que identifique a las personas en edad teórica de educación superior (18 a 24 años) 
g edad_teorica = (edad >= 18 & edad <= 24)

* Se collapsa las suma de los matriculados en educación superior y las personas en edad teórica de educación superior (18 a 24 años), aplicando los pesos por región
collapse (sum) en_superior edad_teorica [pweight=expr], by(region)

*Se calcula la tasa de cobertura neta por región
g tasa_cobertura_bruta = (en_superior / edad_teorica) * 100
list region tasa_cobertura_bruta, clean

restore

*##################################################
* ABRIR BASE DE DATOS ENCUESTA CASEN 2017
*##################################################
clear
use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD Original\Base de datos Casen 2022 STATA_18 marzo 2024.dta"

/* Variable de la casen 2017
 e6a. ¿Cuál fue el nivel educacional más alto alcanzado o el nivel educacional actual?

1 Nunca asistió 
2 Sala cuna 
3 Jardín Infantil (Medio menor y Medio mayor)
4 Prekinder/Kinder (Transición menor y Transición Mayor)
5 Educación Especial (Diferencial)
6 Primaria o Preparatoria (Sistema antiguo)
7 Educación Básica 
8 Humanidades (Sistema Antiguo)
9 Educación Media Científico-Humanista
10 Técnica, Comercial, Industrial o Normalista (Sistema Antiguo)
11 Educación Media Técnica Profesional
12 Técnico Nivel Superior Incompleto (Carreras 1 a 3 años)
13 Técnico Nivel Superior Completo (Carreras 1 a 3 años)
14 Profesional Incompleto (Carreras 4 o más años)
15 Profesional Completo
(Carreras 4 o más años)
16 Postgrado Incompleto 
17 Postgrado Completo
99 No sabe/no responde */

********************************************************************
* BASE DE DATOS ENCUESTA CASEN 2015
********************************************************************
/* e6a ¿Cuál es el nivel más alto alcanzado o el nivel educacional actual?

1 Nunca asistió 
2 Sala cuna
3 Jardín Infantil (Medio menor y Medio mayor)
4 Prekinder / Kinder (Transición menor y Transición Mayor)
5 Educación Especial (Diferencial)
6 Primaria o Preparatoria (Sistema Antiguo)
7 Educación Básica
8 Humanidades (Sistema Antiguo)
9 Educación Media Científico-Humanista
10 Técnica, Comercial, Industrial o Normalista (Sistema Antiguo)
11 Educación Media Técnica Profesional
12 Técnico Nivel Superior Incompleto (Carreras 1 a 3 años)
13 Técnico Nivel Superior Completo (Carreras 1 a 3 años)
14 Profesional Incompleto (Carreras 4 ó más años)
15 Profesional Completo (Carreras 4 ó más años)
16 Postgrado Incompleto
17 Postgrado Completo
99 Sin dato */

********************************************************************
* BASE DE DATOS ENCUESTA CASEN 2013
********************************************************************
/* e6a --> Tipo de nivel educacional actual

1 Nunca asistió
2 Jardín infantil/Sala cuna 
3 Kinder/Pre-kinder 
4 Educación especial (diferencial) 
5 Primaria/Preparatoria (sistema antiguo)
6 Educación Básica 
7 Humanidades (sistema antiguo) 
8 Educación Media Científico-Humanista 
9 Técnica, Comercial, Industrial o Normalista (sistema antiguo)
10 Educación Media Técnica Profesional 
11 Técnico Nivel Superior (carreras de 1 a 3 años)
12 Profesional (carreras de 4 o más años) 
13 Postgrado 
99 NS/NR 

e6c Completó el nivel educacional */


********************************************************************
*  CASEN 2017
*  CASEN 2015
********************************************************************

educ --> nivel educacional

Sin Educ. Formal
Básica Incom.
Básica Compl.
M. Hum. Incompleta
M. Téc. Prof. Incompleta
M. Hum. Completa
M. Téc Completa
Técnico Nivel Superior Incompleta
Técnico Nivel Superior Completo
Profesional Incompleto
Postgrado Incompleto
Profesional Completo
Postgrado Completo
NS/NR

	
	
	
	
	
	
	


