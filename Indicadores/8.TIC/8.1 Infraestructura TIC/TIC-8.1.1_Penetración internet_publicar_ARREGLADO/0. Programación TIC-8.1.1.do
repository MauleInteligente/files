
*#############################################
* BASE DE DATOS ENCUESTA CASEN 2022
*#############################################
clear
use "C:\Users\Usuario\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD31_Encuesta de Acceso, usos y usuarios de Internet\0. Undécima encuesta 2025\BBDD_Subtel2024_03022025.dta", clear
* Reenombrar los nombres de las regiones en la base de datos
label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota" 16 "Ñuble"
label values COD_REGION region_lbl

set more off
set dp comma

*VARIABLES
* ZONA = RURAL O URBANA
* FE_USO = FACTOR DE EXPANSION DE PERSONAS
* FE_HOGAR = FACTOR DE EXPANSION DE HOGAR
* COD_REGION = REGION
* NUM_HOGAR = NUMERO HOGAR
* P1 =  ¿Los miembros de este hogar tienen acceso propio y pagado a Internet desde el hogar, sin importar si lo utilizan o no? (1 si)


tab COD_REGION if COD_REGION==7
gen contar=1
table P1 ZONA if COD_REGION==7 [pweight = POND_HOGAR_FE], contents(sum contar ) row col format(%9.0g)




*######################################################
* BASE DE DATOS ENCUESTA ACCESO Y USO INTERNET 2023
*######################################################

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD31_Encuesta de Acceso, usos y usuarios de Internet\1. Décima Encuesta 2023\BBDD_Acceso_y_uso_Internet_v4.dta"

* Reenombrar los nombres de las regiones en la base de datos
label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota" 16 "Ñuble"
label values COD_REGION region_lbl

set more off
set dp comma

*VARIABLES
* ZONA = RURAL O URBANA
* FE_USO = FACTOR DE EXPANSION DE PERSONAS
* FE_HOGAR = FACTOR DE EXPANSION DE HOGAR
* COD_REGION = REGION
* NUM_HOGAR = NUMERO HOGAR
* P1 =  ¿Los miembros de este hogar tienen acceso propio y pagado a Internet desde el hogar, sin importar si lo utilizan o no? (1 si)

*############################################################################
* NUMERO DE HOGARES CON O SIN ACCESO A INTERNET POR ZONA Y REGIÓN
*############################################################################
preserve
* Crear variable con HOGARES con o sin acceso a internet
gen acceso_internet = (P1 == 1)
gen sin_internet = (P1 == 2)

* Sumar los hogares ponderados con acceso a internet por región y zona
collapse (sum) acceso_internet sin_internet [pweight=FE_HOGAR], by(COD_REGION ZONA)

* Mostrar resultados
browse
restore

*############################################################################
* NUMERO DE HOGARES CON O SIN ACCESO A INTERNET POR REGIÓN
*############################################################################
preserve
* Crear variable con HOGARES con o sin acceso a internet
gen acceso_internet = (P1 == 1)
gen sin_internet = (P1 == 2)

* Sumar los hogares ponderados con acceso a internet por región
collapse (sum) acceso_internet sin_internet [pweight=FE_HOGAR], by(COD_REGION)

* Mostrar resultados
browse
restore

*######################################################
* BASE DE DATOS ENCUESTA ACCESO Y USO INTERNET 2017
*######################################################

import spss using "C:\Users\jacqu\Desktop\BBDD_IX_Encuesta_VFINAL_PUB.sav"

* Reenombrar los nombres de las regiones en la base de datos
label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota"
label values REGION region_lbl

set more off
set dp comma

/*VARIABLES
* ZONA = RURAL O URBANA
* FACTOR_PERSONA = FACTOR DE EXPANSION DE PERSONAS
* FACTOR_HOGAR = FACTOR DE EXPANSION DE HOGAR
* REGION = REGION
* P5 --> El acceso a Internet puede ser con Internet fijo o móvil; vía computador;
*/

*############################################################################
* NUMERO DE HOGARES CON O SIN ACCESO A INTERNET POR ZONA Y REGIÓN
*############################################################################
preserve
* Crear variable con HOGARES CON Y SIN acceso a internet
gen acceso_internet = (P5 == 1)
gen sin_internet = (P5 == 2)

* Sumar los hogares ponderados con acceso a internet por región y zona
collapse (sum) acceso_internet sin_internet [pweight=FACTOR_HOGAR], by(REGION ZONA)

* Mostrar resultados
browse
restore


*############################################################################
* NUMERO DE HOGARES QUE TIENEN ACCESO A INTERNET POR REGIÓN
*############################################################################
preserve
* Crear variable con HOGARES que tienen acceso a internet
gen acceso_internet = (P5 == 1)
gen sin_internet = (P5 == 2)

* Sumar los hogares ponderados con acceso a internet por región y zona
collapse (sum) acceso_internet sin_internet [pweight=FACTOR_HOGAR], by(REGION)

* Mostrar resultados
browse
restore

*######################################################
* BASE DE DATOS ENCUESTA ACCESO Y USO INTERNET 2016
*######################################################

import spss using "C:\Users\jacqu\Desktop\BASE_DATOS_SUBTEL_8A_ENCUESTA_ACCESO_VF.sav"

* Reenombrar los nombres de las regiones en la base de datos
label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota"
label values regionfinal region_lbl

set more off
set dp comma

/*VARIABLES
* zona_cod = URBANA o RURAL
* FACT_PER = FACTOR DE EXPANSION DE PERSONAS
* FACT_HOGAR = FACTOR DE EXPANSION DE HOGAR
* regionfinal = REGION
* P5 --> P5.  ¿Los miembros de este hogar tienen acceso (PAGADO Y PROPIO) a Internet DES
*/

*############################################################################
* NUMERO DE HOGARES CON O SIN ACCESO A INTERNET POR ZONA Y REGIÓN
*############################################################################
preserve
* Crear variable con HOGARES CON Y SIN acceso a internet
gen acceso_internet = (P5 == 1)
gen sin_internet = (P5 == 2)

* Sumar los hogares ponderados con acceso a internet por región y zona
collapse (sum) acceso_internet sin_internet [pweight=FACT_HOGAR], by(zona_cod regionfinal)

* Mostrar resultados
browse
restore

*############################################################################
* NUMERO DE HOGARES QUE TIENEN ACCESO A INTERNET POR REGIÓN
*############################################################################
preserve
* Crear variable con HOGARES que tienen acceso a internet
gen acceso_internet = (P5 == 1)
gen sin_internet = (P5 == 2)

* Sumar los hogares ponderados con acceso a internet por región y zona
collapse (sum) acceso_internet sin_internet [pweight=FACT_HOGAR], by(regionfinal)

* Mostrar resultados
browse
restore

*######################################################
* BASE DE DATOS ENCUESTA ACCESO Y USO INTERNET 2015
*######################################################

import spss using "C:\Users\jacqu\Desktop\SUB_NACIONAL_ENTREVISTADO_VF_VPUBL.sav"

* Reenombrar los nombres de las regiones en la base de datos
label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota"
label values REGION region_lbl

set more off
set dp comma

/*VARIABLES
* ZONA = URBANA o RURAL
* FACTOR = FACTOR DE EXPANSION
* REGION = REGION
* P5 --> P5.  ¿Los miembros de este hogar tienen acceso (PAGADO Y PROPIO) a Internet DES
*/

*############################################################################
* NUMERO DE HOGARES CON O SIN ACCESO A INTERNET POR ZONA Y REGIÓN
*############################################################################
preserve
* Crear variable con HOGARES CON Y SIN acceso a internet
gen acceso_internet = (P5 == 1)
gen sin_internet = (P5 == 2)

* Sumar los hogares ponderados con acceso a internet por región y zona
collapse (sum) acceso_internet sin_internet [pweight=FACTOR], by(ZONA REGION)

* Mostrar resultados
browse
restore

*############################################################################
* NUMERO DE HOGARES QUE TIENEN ACCESO A INTERNET POR REGIÓN
*############################################################################
preserve
* Crear variable con HOGARES que tienen acceso a internet
gen acceso_internet = (P5 == 1)
gen sin_internet = (P5 == 2)

* Sumar los hogares ponderados con acceso a internet por región y zona
collapse (sum) acceso_internet sin_internet [pweight=FACTOR], by(REGION)

* Mostrar resultados
browse
restore
