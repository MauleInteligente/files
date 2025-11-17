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

set more off
set dp comma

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

*#############################################################
* Tasa de cobertura neta en educación media
*#############################################################
preserve
*Se define (declara) el diseño de la encuesta antes de realizar análisis con datos muestrales.
svyset [pweight=expr]

* Se crea una variable binaria (1 si la persona está matriculada en Educación Media, 0 en caso contrario) y tiene entre 14 a 17 años.
gen en_media = e6a_asiste == 9 | e6a_asiste==11 if inrange(edad, 14, 17)
tab edad en_media
* Calcula la proporción de personas matriculadas en Educación Media dentro del grupo de 14 a 17 años.
svy: mean en_media if inrange(edad, 14, 17)

*Desglosa el cálculo por región, mostrando la tasa de cobertura neta
svy: mean en_media if inrange(edad, 14, 17), over(region)
restore

*#############################################################
**COMPROBACIÓN SIN COMANDO svyset
*#############################################################
preserve
* Se crea una variable binaria (1 si la persona está matriculada en Educación Media, 0 en caso contrario) y tiene entre 14 a 17 años.
g en_media = e6a_asiste == 9 | e6a_asiste==11 if inrange(edad, 14, 17)
tab edad en_media

* Se genera dummy de la población de 14 - 17 años 
g grupo_edad = (edad >= 14 & edad <= 17)

* Se collapsa las suma de los matriculados en educación media aplicando los pesos por región
collapse (sum) en_media grupo_edad [pweight=expr], by(region)

*Se calcula la tasa de cobertura neta por región
g tasa_cobertura_neta = (en_media / grupo_edad) * 100
list region tasa_cobertura_neta, clean
restore

********************************************************************
*  CASEN 2017
*  CASEN 2015 
********************************************************************

* NO EXISTE LA VARIABLE --> e6a_asiste = ¿Cuál es el nivel educacional al que asiste?
/* e6a ¿Cuál es el nivel más alto alcanzado o el nivel educacional actual? --- buscar respuesta en presente...

