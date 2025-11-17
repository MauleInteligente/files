
*#############################################
* BASE DE DATOS ENCUESTA CASEN 2022
*#############################################
use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD Original\Base de datos Casen 2022 STATA_18 marzo 2024.dta"

* Reenombrar los nombres de las regiones en la base de datos
label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota" 16 "Ñuble"
label values region region_lbl

*#################################################################
* Penetración de TIC en los hogares según tipo de dispositivo
*#################################################################

/*
r17a. Acceso a Internet en la vivienda: Banda ancha fija
r17b. Acceso a Internet en la vivienda: Banda ancha móvil (módem, Wifi o USB)
r17c. Acceso a Internet en la vivienda: Teléfono móvil
r17d. Acceso a Internet en la vivienda: Tablet u otro dispositivo
r17e. Acceso a Internet en la vivienda: Internet satelital
*/

* Crear una tabla de conteo por región para cada tipo de acceso
gen acceso_fijo = (r17a == 1)
gen acceso_movil = (r17b == 1)
gen acceso_movil_tel = (r17c == 1)
gen acceso_tablet = (r17d == 1)
gen acceso_satelital = (r17e == 1)

* Contar personas con acceso a cada tipo de Internet por región usando el factor de expansión
collapse (count) acceso_fijo acceso_movil acceso_movil_tel acceso_tablet acceso_satelital [pw=expr], by(region)

* Mostrar resultados
browse


*#############################################
* BASE DE DATOS ENCUESTA CASEN 2017
*#############################################

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD Original\Casen 2017.dta"
 
* Reenombrar los nombres de las regiones en la base de datos
label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota" 16 "Ñuble"
label values region region_lbl

*#############################################
* BASE DE DATOS ENCUESTA CASEN 2015
*#############################################
clear
use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD Original\Casen 2015.dta"
set more off
set dp comma
* Reenombrar los nombres de las regiones en la base de datos
label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota" 16 "Ñuble"
label values region region_lbl



*#############################################
* BASE DE DATOS ENCUESTA CASEN 2013
*#############################################
clear
use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD Original\casen_2013_mn_b_principal.dta"
set more off
set dp comma
* Reenombrar los nombres de las regiones en la base de datos
label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota" 16 "Ñuble"
label values region region_lbl
