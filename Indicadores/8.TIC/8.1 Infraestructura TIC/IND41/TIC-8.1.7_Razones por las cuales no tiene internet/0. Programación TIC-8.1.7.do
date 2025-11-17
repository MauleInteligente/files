
*######################################################
* BASE DE DATOS ENCUESTA ACCESO Y USO INTERNET 2023
*######################################################

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD31_Encuesta de Acceso, usos y usuarios de Internet\1. Décima Encuesta 2023\BD Original\BBDD_Acceso_y_uso_Internet_v4.dta", clear

* Reenombrar los nombres de las regiones en la base de datos
label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota" 16 "Ñuble"
label values COD_REGION region_lbl

set more off
set dp comma

*VARIABLES
* ZONA = RURAL O URBANA
* FE_HOGAR = FACTOR DE EXPANSION DE HOGAR
* COD_REGION = REGION
* NUM_HOGAR = NUMERO HOGAR
* P1 =  ¿Los miembros de este hogar tienen acceso propio y pagado a Internet desde el hogar, sin importar si lo utilizan o no? (1 si)
* P13 ¿Por cuál o cuáles de estas razones los miembros de este hogar no tienen acceso a internet propio y pagado
mediante banda ancha fija, ya sea por cable/fibra o WiFi?

*##########################################################################
* Razones por las que no tiene internet móvil en el hogar por REGIÓN y ZONA
*##########################################################################
preserve
* Filtrar solo hogares con internet fijo pagado
keep if P1 == 2

* Crear variables dummy para cada razón
gen nosaben = (P13_1 == 1)
gen no_util= (P13_2 == 1)
gen fuera_hogar = (P13_3 == 1)
gen no_saben_usarPC = (P13_4 == 1)
gen no_saben_internet = (P13_5 == 1)
gen confianza = (P13_6 == 1)
gen costo_equipo = (P13_7 == 1)
gen costo_servicio = (P13_8 == 1)
gen no_hay_internet = (P13_9 == 1)
gen prefiere_movil = (P13_10 == 1)
gen redes_publicas = (P13_11 == 1)
gen mas_cara_fija = (P13_12 == 1)
gen movil = (P13_13 == 1)
gen comparte_internet = (P13_14 == 1)
gen velocidad_baja = (P13_15 == 1)
gen experiencia = (P13_16 == 1)
gen otros_lugares = (P13_17 == 1)
gen red_terceros = (P13_18 == 1)
gen privacidad = (P13_19 == 1)

* Crear variable de total de hogares sin internet fijo
gen sin_internet = 1

* Sumar hogares ponderados con cada razón, por región
collapse (sum) nosaben no_util fuera_hogar no_saben_usarPC no_saben_internet confianza costo_equipo costo_servicio no_hay_internet prefiere_movil redes_publicas mas_cara_fija movil comparte_internet velocidad_baja experiencia otros_lugares red_terceros privacidad sin_internet [pweight=FE_HOGAR], by(COD_REGION ZONA)

* Calcular porcentajes
gen pct_nosaben = (nosaben / sin_internet)*100
gen pct_no_util= (no_util / sin_internet)*100
gen pct_fuera_hogar = (fuera_hogar / sin_internet)*100
gen pct_no_saben_usarPC = (no_saben_usarPC / sin_internet)*100
gen pct_no_saben_internet = (no_saben_internet / sin_internet)*100
gen pct_confianza = (confianza / sin_internet)*100
gen pct_costo_equipo = (costo_equipo / sin_internet)*100
gen pct_costo_servicio = (costo_servicio / sin_internet)*100
gen pct_no_hay_internet = (no_hay_internet / sin_internet)*100
gen pct_prefiere_movil = (prefiere_movil / sin_internet)*100
gen pct_redes_publicas = (redes_publicas / sin_internet)*100
gen pct_mas_cara_fija = (mas_cara_fija / sin_internet)*100
gen pct_movil = (movil / sin_internet)*100
gen pct_comparte_internet = (comparte_internet / sin_internet)*100
gen pct_velocidad_baja = (velocidad_baja / sin_internet)*100
gen pct_experiencia = (experiencia / sin_internet)*100
gen pct_otros_lugares = (otros_lugares / sin_internet)*100
gen pct_red_terceros = (red_terceros / sin_internet)*100
gen pct_privacidad = (privacidad / sin_internet)*100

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

*##########################################################################
* Razones por las que no tiene internet móvil en el hogar por REGIÓN y ZONA
*##########################################################################
preserve
* Filtrar solo hogares con internet fijo pagado
keep if P5 == 2

* Crear variables dummy para cada razón
gen nosaben = (P16_11 == 1)
gen no_util= (P16_21 == 2)
gen sin_interes = (P16_3 == 3)
gen fuera_hogar = (P16_4 == 4)
gen no_saben_usarPC = (P16_5 == 5)
gen no_saben_internet = (P16_6 == 6)
gen confianza = (P16_7 == 7)
gen costo_equipo = (P16_8 == 8)
gen costo_servicio = (P16_9 == 9)
gen no_hay_internet = (P16_10 == 10)
gen otros_lugares = (P16_12 == 11)
gen red_terceros = (P16_13 == 12)
gen privacidad = (P16_14 == 13)

* Crear variable de total de hogares sin internet fijo
gen sin_internet = 1

* Sumar hogares ponderados con cada razón, por región
collapse (sum) nosaben no_util sin_interes fuera_hogar no_saben_usarPC no_saben_internet confianza costo_equipo costo_servicio no_hay_internet otros_lugares red_terceros privacidad sin_internet [pweight=FACTOR_HOGAR], by(REGION ZONA)

* Calcular porcentajes
gen pct_nosaben = (nosaben / sin_internet)*100
gen pct_no_util = (no_util / sin_internet)*100
gen pct_sin_interes= (sin_interes / sin_internet)*100
gen pct_fuera_hogar = (fuera_hogar / sin_internet)*100
gen pct_no_saben_usarPC = (no_saben_usarPC / sin_internet)*100
gen pct_no_saben_internet = (no_saben_internet / sin_internet)*100
gen pct_confianza = (confianza / sin_internet)*100
gen pct_costo_equipo = (costo_equipo / sin_internet)*100
gen pct_costo_servicio = (costo_servicio / sin_internet)*100
gen pct_no_hay_internet = (no_hay_internet / sin_internet)*100
gen pct_otros_lugares = (otros_lugares / sin_internet)*100
gen pct_red_terceros = (red_terceros / sin_internet)*100
gen pct_privacidad = (privacidad / sin_internet)*100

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

*##########################################################################
* Razones por las que no tiene internet móvil en el hogar por REGIÓN y ZONA
*##########################################################################
preserve
* Filtrar solo hogares con internet fijo pagado
keep if P5 == 2

* Crear variables dummy para cada razón
gen nosaben = (P1601 == 1)
gen no_util= (P1602 == 1)
gen sin_interes = (P1603 == 1)
gen fuera_hogar = (P1604 == 1)
gen no_saben_usarPC = (P1605 == 1)
gen no_saben_internet = (P1606 == 1)
gen confianza = (P1607 == 1)
gen costo_equipo = (P1608 == 1)
gen costo_servicio = (P1609 == 1)
gen no_hay_internet = (P1610 == 1)
gen otros_lugares = (P1611 == 1)
gen red_terceros = (P1612 == 1)
gen privacidad = (P1613 == 1)

* Crear variable de total de hogares sin internet fijo
gen sin_internet = 1

* Sumar hogares ponderados con cada razón, por región
collapse (sum) nosaben no_util sin_interes fuera_hogar no_saben_usarPC no_saben_internet confianza costo_equipo costo_servicio no_hay_internet otros_lugares red_terceros privacidad sin_internet [pweight=FACT_HOGAR], by(regionfinal zona_cod)

* Calcular porcentajes
gen pct_nosaben = (nosaben / sin_internet)*100
gen pct_no_util = (no_util / sin_internet)*100
gen pct_sin_interes= (sin_interes / sin_internet)*100
gen pct_fuera_hogar = (fuera_hogar / sin_internet)*100
gen pct_no_saben_usarPC = (no_saben_usarPC / sin_internet)*100
gen pct_no_saben_internet = (no_saben_internet / sin_internet)*100
gen pct_confianza = (confianza / sin_internet)*100
gen pct_costo_equipo = (costo_equipo / sin_internet)*100
gen pct_costo_servicio = (costo_servicio / sin_internet)*100
gen pct_no_hay_internet = (no_hay_internet / sin_internet)*100
gen pct_otros_lugares = (otros_lugares / sin_internet)*100
gen pct_red_terceros = (red_terceros / sin_internet)*100
gen pct_privacidad = (privacidad / sin_internet)*100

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

*##########################################################################
* Razones por las que no tiene internet móvil en el hogar por REGIÓN y ZONA
*##########################################################################

