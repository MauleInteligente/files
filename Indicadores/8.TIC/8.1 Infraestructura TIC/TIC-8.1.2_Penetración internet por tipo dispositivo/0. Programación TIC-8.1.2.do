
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

/* VARIABLES DE LA BASE DE DATOS A UTILIZAR
r17a. Acceso a Internet en la vivienda: Banda ancha fija
r17b. Acceso a Internet en la vivienda: Banda ancha móvil (módem, Wifi o USB)
r17c. Acceso a Internet en la vivienda: Teléfono móvil
r17d. Acceso a Internet en la vivienda: Tablet u otro dispositivo
r17e. Acceso a Internet en la vivienda: Internet satelital
*/

preserve
* Crear una tabla de conteo por región para cada tipo de acceso
gen acceso_fijo = (r17a == 1)
gen acceso_movil = (r17b == 1)
gen acceso_movil_tel = (r17c == 1)
gen acceso_tablet = (r17d == 1)
gen acceso_satelital = (r17e == 1)

* Contar personas con acceso a cada tipo de Internet por región usando el factor de expansión
collapse (sum) acceso_fijo acceso_movil acceso_movil_tel acceso_tablet acceso_satelital [pweight=expr], by(region)

* Mostrar resultados
browse
restore


*#############################################
* BASE DE DATOS ENCUESTA CASEN 2017
*#############################################

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD Original\Casen 2017.dta"
 
* Reenombrar los nombres de las regiones en la base de datos
label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota" 16 "Ñuble"
label values region region_lbl

/* VARIABLES DE LA BASE DE DATOS A UTILIZAR
r17a. ¿Tiene acceso a conexión pagada: Banda ancha fija
r17b. ¿Tiene acceso a conexión pagada: Banda ancha móvil
r17c. ¿Tiene acceso a conexión pagada: Teléfono móvil con plan de datos que permite conexión a internet (smartphone)
r17d. ¿Tiene acceso a conexión pagada: Tablet o dispositivo con plan de datos que permite conexión a internet?
*/

preserve
* Crear una tabla de conteo por región para cada tipo de acceso
gen acceso_fijo = (r17a == 1)
gen acceso_movil = (r17b == 1)
gen acceso_movil_tel = (r17c == 1)
gen acceso_tablet = (r17d == 1)

* Contar personas con acceso a cada tipo de Internet por región usando el factor de expansión
collapse (sum) acceso_fijo acceso_movil acceso_movil_tel acceso_tablet [pweight=expr], by(region)

* Mostrar resultados
browse
restore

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

/* VARIABLES DE LA BASE DE DATOS A UTILIZAR
r15a. ¿Tiene Ud. o algún miembro del hogar acceso a: Banda ancha fija contratada?
r15b. ¿Tiene Ud. o algún miembro del hogar acceso a: Banda ancha fija prepago?
r15c. ¿Tiene Ud. o algún miembro del hogar acceso a: Banda ancha móvil (Modem, USB), contratado?
r15d. ¿Tiene Ud. o algún miembro del hogar acceso a: Banda ancha móvil (Modem, USB), prepago?
r15e. ¿Tiene Ud. o algún miembro del hogar acceso a: Teléfono móvil con internet (Smartphone)?
r15f- ¿Tiene Ud. o algún miembro del hogar acceso a: Tablet u otro dispositivo con Internet?
*/

preserve
* Crear variables binarias para cada tipo de acceso
gen fija_contrato = (r15a == 1) if !missing(r15a)
gen fija_prepago = (r15b == 1) if !missing(r15b)
gen movil_contrato = (r15c == 1) if !missing(r15c)
gen movil_prepago = (r15d == 1) if !missing(r15d)
gen acceso_movil_tel = (r15e == 1) if !missing(r15e)
gen acceso_tablet = (r15f == 1) if !missing(r15f)

* Contar personas con acceso a cada tipo de Internet por región usando el factor de expansión
collapse (sum) fija_contrato fija_prepago movil_contrato movil_prepago acceso_movil_tel acceso_tablet [pweight=expr], by(region)

* Mostrar resultados
browse
restore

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

/* VARIABLES DE LA BASE DE DATOS A UTILIZAR
r14a --> Acceso a Banda ancha fija contratada
r14b --> Acceso a Banda ancha fija prepago
r14c --> Acceso a Banda ancha móvil (Modem, USB), contratado
r14d --> Acceso a Banda ancha móvil (Modem, USB), prepago
r14e --> Acceso a Teléfono móvil con internet (Smartphone)
r14f --> Acceso a Tablet u otro dispositivo con Internet
*/

preserve
* Crear variables binarias para cada tipo de acceso
gen fija_contrato = (r14a == 1) if !missing(r14a)
gen fija_prepago = (r14b == 1) if !missing(r14b)
gen movil_contrato = (r14c == 1) if !missing(r14c)
gen movil_prepago = (r14d == 1) if !missing(r14d)
gen acceso_movil_tel = (r14e == 1) if !missing(r14e)
gen acceso_tablet = (r14f == 1) if !missing(r14f)

* Contar personas con acceso a cada tipo de Internet por región usando el factor de expansión
collapse (sum) fija_contrato fija_prepago movil_contrato movil_prepago acceso_movil_tel acceso_tablet [pweight=expr], by(region)

* Mostrar resultados
browse
restore