
*######################################################
* BASE DE DATOS ENCUESTA ACCESO Y USO INTERNET 2023
*######################################################
clear
use "C:\Users\Usuario\Dropbox\Espacio familiar (1)\Maule inteligente\22.Indice Regional de Innovación (IRI)\2024\1. Bases de datos\1. Décima Encuesta 2023\BBDD_Acceso_y_uso_Internet_v4.dta", clear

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
gen contar=1
table P10 ZONA if COD_REGION==7 [pweight =FE_HOGAR], contents(sum contar ) row col format(%9.0g)

*############################################################################
* Servicio contratado en el hogar
*############################################################################
preserve
* Sumar los hogares ponderados con acceso a internet dedicado por región
collapse (sum) NUM_HOGAR [pweight=FE_HOGAR], by(COD_REGION P10)

* Paso 3: Reemplazar valores vacíos por 99
replace P10 = 99 if missing(P10)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide NUM_HOGAR, i(COD_REGION) j(P10)

* Mostrar resultados
browse
restore

*############################################################################
* Servicio contratado en el hogar por zona
*############################################################################
preserve
* Sumar los hogares ponderados con acceso a internet dedicado por región
collapse (sum) NUM_HOGAR [pweight=FE_HOGAR], by(COD_REGION P10 ZONA)

* Paso 3: Reemplazar valores vacíos por 99
replace P10 = 99 if missing(P10)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide NUM_HOGAR, i(COD_REGION ZONA) j(P10)

* Mostrar resultados
browse
restore

*######################################################
* BASE DE DATOS ENCUESTA ACCESO Y USO INTERNET 2017
*######################################################
clear
use "C:\Users\Usuario\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD31_Encuesta de Acceso, usos y usuarios de Internet\2. Nóvena Encuesta 2017\BD original\BBDD_IX_Encuesta_VFINAL_PUB.dta"
gen contar=1
table P10 ZONA if REGION==7 [pweight =FACTOR_HOGAR], contents(sum contar ) row col format(%9.0g)


*######################################################
* BASE DE DATOS ENCUESTA ACCESO Y USO INTERNET 2016
*######################################################

use "C:\Users\Usuario\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD31_Encuesta de Acceso, usos y usuarios de Internet\4. Septima encuesta 2015\BD Original\SUB_NACIONAL_ENTREVISTADO_VF_VPUBL.dta", clear

gen contar=1
table P10 ZONA if REGION==7 [pweight =FACTOR], contents(sum contar ) row col format(%9.0g)



*######################################################
* BASE DE DATOS ENCUESTA ACCESO Y USO INTERNET 2015
*######################################################

use "C:\Users\Usuario\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD31_Encuesta de Acceso, usos y usuarios de Internet\4. Septima encuesta 2015\BD Original\SUB_NACIONAL_ENTREVISTADO_VF_VPUBL.dta", clear

gen contar=1
table P10 ZONA if REGION==7 [pweight =FACTOR], contents(sum contar ) row col format(%9.0g)



Q9_1 Q9_2 Q24_5 Q24_6 Q24_7 Q24_8


















import spss using "C:\Users\jacqu\Desktop\BBDD_IX_Encuesta_VFINAL_PUB.sav"

* Reenombrar los nombres de las regiones en la base de datos
label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota"
label values REGION region_lbl

set more off
set dp comma

*############################################################################
* Servicio contratado en el hogar
*############################################################################
* Variables:
* IDENTIFICADOR: numero identificador de la encuesta
* FACTOR_HOGAR. factor de expansión de la encuesta
* REGION: region
* P10.- ¿Cuál de estos servicios tiene contratados usted? 

* Crear variable auxiliar
gen uno = 1
* Crear variable ponderada
gen uno_pond = uno * FACTOR_HOGAR
* Opcional: codificar missing en P10 si lo deseas
replace P10 = 99 if missing(P10)
* Usar table con variable ya ponderada
table (REGION) (P10), stat(sum uno_pond) nformat(%5.0f)


*############################################################################
* Servicio contratado en el hogar por zona
*############################################################################

preserve
* Crear variable auxiliar para contar hogares
gen uno = 1

* Reemplazar missing en P10 si es necesario (opcional)
replace P10 = 99 if missing(P10)

* Colapsar por región y tipo de servicio, usando ponderador
collapse (sum) hogar_ponderado = uno [pweight=FACTOR_HOGAR], by(REGION P10 ZONA)

* Convertir la tabla a formato ancho (servicios en columnas)
reshape wide hogar_ponderado, i(REGION ZONA) j(P10)

* Ver resultados
browse
restore


