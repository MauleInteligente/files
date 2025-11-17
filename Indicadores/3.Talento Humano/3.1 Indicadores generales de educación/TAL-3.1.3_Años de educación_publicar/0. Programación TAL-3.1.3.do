*##########################################################
* ABRIR BASE DE DATOS ENCUESTA CASEN 2022
*##########################################################
clear
*use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD Original\Base de datos Casen 2022 STATA_18 marzo 2024.dta"
use "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD Original\Base de datos Casen 2022 STATA_18 marzo 2024.dta"

***********************************************************************************************
* COLOCAR ETIQUETAS A LA VARIABLE REGIÓN DE LA BASE DE DATOS
***********************************************************************************************

label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota" 16 "Ñuble"
label values region region_lbl

set more off
set dp comma

***********************************************************************************************
* Esperanza de vida escolar (Años de escolaridad)
***********************************************************************************************
preserve
*El prefijo svy en Stata se usa para realizar análisis estadísticos considerando el diseño muestral complejo de encuestas como la CASEN 2022.
*Esto permite obtener estimaciones representativas de la población, ajustando por el factor de expansión (expr)
svyset [pweight=expr] 

* Calcula el promedio ponderado de la variable esc (años de escolaridad) y Filtra la población de 15 años o más.
svy: mean esc if edad >= 15  

* Genera resultados desglosados por región, mostrando el promedio de años de escolaridad en cada una.
svy: mean esc if edad >= 15, over(region) 
restore

/*Por qué usar svy en encuestas como CASEN? Corrige el sesgo muestral aplicando el factor de expansión (expr).
    Mejora la precisión mediante errores estándar ajustados. Permite estimaciones representativas a nivel nacional y regional */
	
*################################################################
preserve
**COMPROBACIÓN SIN COMANDO svyset
* Se filtra la población >15 años 
keep if edad >= 15

* Se collapsa la media de los años de escolaridad aplicando los pesos por región, obeteniendo la esperanza de vida escolar por región
collapse (mean) esc [pweight=expr], by(region)
format esc %12.5f  // Muestra 8 decimales
list region esc, clean
restore

*##########################################################
* ABRIR BASE DE DATOS ENCUESTA CASEN 2017
*##########################################################

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD Original\Casen 2017.dta"

label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota" 16 "Ñuble"
label values region region_lbl

set more off
set dp comma

preserve
* Se filtra la población >15 años 
keep if edad >= 15

* Se collapsa la media de los años de escolaridad aplicando los pesos por región, obeteniendo la esperanza de vida escolar por región
collapse (mean) esc [pweight=expr], by(region)
format esc %12.5f  // Muestra 8 decimales
browse
restore

*##########################################################
* ABRIR BASE DE DATOS ENCUESTA CASEN 2015
*##########################################################

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD Original\Casen 2015.dta"


label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota" 16 "Ñuble"
label values region region_lbl

set more off
set dp comma

preserve
* Se filtra la población >15 años 
keep if edad >= 15

* Se collapsa la media de los años de escolaridad aplicando los pesos por región, obeteniendo la esperanza de vida escolar por región
collapse (mean) esc [pweight=expr], by(region)
format esc %12.5f  // Muestra 8 decimales
browse
restore

*##########################################################
* ABRIR BASE DE DATOS ENCUESTA CASEN 2013
*##########################################################


label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota" 16 "Ñuble"
label values region region_lbl

set more off
set dp comma

preserve
* Se filtra la población >15 años 
keep if edad >= 15

* Se collapsa la media de los años de escolaridad aplicando los pesos por región, obeteniendo la esperanza de vida escolar por región
collapse (mean) esc [pweight=expr], by(region)
format esc %12.5f  // Muestra 8 decimales
browse
restore