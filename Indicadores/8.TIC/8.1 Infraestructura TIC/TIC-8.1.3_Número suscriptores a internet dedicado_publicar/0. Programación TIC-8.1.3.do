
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
* P4_1 --> BANDA ANCHA FIJA [ADSL / CABLE MODEM / FIBRA ÓPTICA / OTRA] YA SEA POR CABLE O W

*############################################################################
* Número de suscriptores a internet dedicado
*############################################################################
preserve
* Crear variable con HOGARES que tienen acceso a internet
gen internet_dedicado = (P4_1 == 1)

* Sumar los hogares ponderados con acceso a internet dedicado por región
collapse (sum) internet_dedicado [pweight=FE_USO], by(COD_REGION)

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

* P7_A_1 - ¿Dispone usted de alguna o algunas de las siguientes FOrmas ACCESO par BANDA ANCHA FIJA  [ADSL / CABLE MODEM /

*############################################################################
* Número de suscriptores a internet dedicado
*############################################################################
preserve
* Sumar los hogares ponderados con acceso a internet dedicado por región
collapse (sum) P7_A_1 [pweight=FACTOR_PERSONA], by(REGION)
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

* P7A1 --> Utiliza un acceso telefónico (ADSL o fibra óptica) o cable para conectar un e
*############################################################################
* Número de suscriptores a internet dedicado
*############################################################################
preserve
gen acceso_adsl = (P7A1 == 1)

* Sumar los hogares ponderados con acceso a internet dedicado por región
collapse (sum) acceso_adsl [pweight=FACT_PER], by(regionfinal)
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

* P7A_1 --> forma de acceso --> VERIFICAR VARIABLE CUANDO SE LOGRE EL DICCIONARIO DE DATOS DE LA ENCUESTA
*############################################################################
* Número de suscriptores a internet dedicado
*############################################################################
preserve
gen acceso_adsl = (P7A_1 == 1)

* Sumar los hogares ponderados con acceso a internet dedicado por región
collapse (sum) acceso_adsl [pweight=FACTOR], by(REGION)
browse
restore
