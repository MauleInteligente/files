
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
* FE_HOGAR = FACTOR DE EXPANSION DE HOGAR
* FE_USO = FACTOR DE EXPANSION DE PERSONAS
* COD_REGION = REGION
* P10.- ¿Cuál de estos servicios tiene contratados usted? 


*############################################################################################
* Distribución DE HOGARES CON conexiones de Banda ancha móvil o internet móvil POR REGIÓN
*############################################################################################
preserve
* Crear variable con tipos de acceso móvil
gen cuatro_g = (P12_1 == 1)
gen cinco_g = (P12_21 == 1)
gen ninguna = (P12_3 == 1)
gen no_sabe = (P12_99 == 1)

* Sumar las personas con acceso a internet movil por región 
collapse (sum) cuatro_g cinco_g ninguna no_sabe [pweight=FE_HOGAR], by(COD_REGION)

* Calcular el total por región
gen total = cuatro_g + no_tiene + no_sabe + cinco_g

* Calcular los porcentajes
gen pct_cuatro_g = (cuatro_g / total) * 100
gen pct_no_tiene = (no_tiene / total) * 100
gen pct_no_sabe = (no_sabe / total) * 100
gen pct_cinco_g = (cinco_g / total) * 100

* Mostrar resultados
browse
restore

*####################################################################################################
* Distribución DE HOGARES CON conexiones de Banda ancha móvil o internet móvil por REGION Y ZONA
*####################################################################################################
preserve
* Crear variable con tipos de acceso móvil
gen cuatro_g = (P12_1 == 1)
gen cinco_g = (P12_21 == 1)
gen ninguna = (P12_3 == 1)
gen no_sabe = (P12_99 == 1)

* Sumar las personas con acceso a internet movil por región 
collapse (sum) cuatro_g cinco_g ninguna no_sabe [pweight=FE_HOGAR], by(COD_REGION ZONA)

* Calcular el total por región
gen total = cuatro_g + no_tiene + no_sabe + cinco_g

* Calcular los porcentajes
gen pct_cuatro_g = (cuatro_g / total) * 100
gen pct_no_tiene = (no_tiene / total) * 100
gen pct_no_sabe = (no_sabe / total) * 100
gen pct_cinco_g = (cinco_g / total) * 100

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

* VARIABLE
* P_14_1 -->¿Alguna o algunas de las conexiones de Banda ancha móvil o internet móvil para conectarse desde teléfono o Tablet a Internet, tiene sistema 4G?

*############################################################################################
* Distribución DE HOGARES CON conexiones de Banda ancha móvil (4G) POR REGIÓN
*############################################################################################

preserve
* Crear variable con tipos de acceso móvil
gen cuatro_g = (P_14_1 == 1)
gen no_tiene = (P_14_1 == 2)
gen no_sabe = (P_14_1 == 9)

* Sumar las personas con acceso a internet movil por región 
collapse (sum) cuatro_g no_tiene no_sabe [pweight=FACTOR_HOGAR], by(REGION)

* Calcular el total por región
gen total = cuatro_g + no_tiene + no_sabe

* Calcular los porcentajes
gen pct_cuatro_g = (cuatro_g / total) * 100
gen pct_no_tiene = (no_tiene / total) * 100
gen pct_no_sabe = (no_sabe / total) * 100

* Mostrar resultados
browse
restore

*############################################################################################
* Distribución DE HOGARES CON conexiones de Banda ancha móvil (4G) POR REGIÓN y ZONA
*############################################################################################

preserve
* Crear variable con tipos de acceso móvil
gen cuatro_g = (P_14_1 == 1)
gen no_tiene = (P_14_1 == 2)
gen no_sabe = (P_14_1 == 9)

* Sumar las personas con acceso a internet movil por región 
collapse (sum) cuatro_g no_tiene no_sabe [pweight=FACTOR_HOGAR], by(REGION ZONA)

* Calcular el total por región
gen total = cuatro_g + no_tiene + no_sabe

* Calcular los porcentajes
gen pct_cuatro_g = (cuatro_g / total) * 100
gen pct_no_tiene = (no_tiene / total) * 100
gen pct_no_sabe = (no_sabe / total) * 100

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

/* P.15.1 Usted mencionó que en el hogar se conectan a Internet móvil, ya sea a través de Banda Ancha móvil USB, TABLET o
Smartphone. ¿Alguna o algunas de estas conexiones tiene Internet con sistema 4G? */

*############################################################################################
* Distribución DE HOGARES CON conexiones de Banda ancha móvil (4G) POR REGIÓN
*############################################################################################

preserve
* Crear variable con tipos de acceso móvil
gen cuatro_g = (P15_1 == 1)
gen no_tiene = (P15_1 == 2)
* NOTA: En el cuestionario dice que le dan el valor 9 a la opción "No sabe" pero en la base de datos le asignaron el número 3
gen no_sabe = (P15_1 == 3)

* Sumar las personas con acceso a internet móvil por región 
collapse (sum) cuatro_g no_tiene no_sabe [pweight=FACT_HOGAR], by(regionfinal)

* Calcular el total por región
gen total = cuatro_g + no_tiene + no_sabe

* Calcular los porcentajes
gen pct_cuatro_g = (cuatro_g / total) * 100
gen pct_no_tiene = (no_tiene / total) * 100
gen pct_no_sabe = (no_sabe / total) * 100

* Mostrar resultados
browse
restore

*############################################################################################
* Distribución DE HOGARES CON conexiones de Banda ancha móvil (4G) POR REGIÓN y ZONA
*############################################################################################

preserve
* Crear variable con tipos de acceso móvil
gen cuatro_g = (P15_1 == 1)
gen no_tiene = (P15_1 == 2)
* NOTA: En el cuestionario dice que le dan el valor 9 a la opción "No sabe" pero en la base de datos le asignaron el número 3
gen no_sabe = (P15_1 == 3)

* Sumar las personas con acceso a internet movil por región 
collapse (sum) cuatro_g no_tiene no_sabe [pweight=FACT_HOGAR], by(regionfinal zona_cod)

* Calcular el total por región
gen total = cuatro_g + no_tiene + no_sabe

* Calcular los porcentajes
gen pct_cuatro_g = (cuatro_g / total) * 100
gen pct_no_tiene = (no_tiene / total) * 100
gen pct_no_sabe = (no_sabe / total) * 100

* Mostrar resultados
browse
restore