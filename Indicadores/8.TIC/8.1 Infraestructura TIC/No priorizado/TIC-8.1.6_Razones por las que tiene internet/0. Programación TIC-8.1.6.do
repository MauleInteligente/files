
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

*##########################################################################
* Razones por las que tiene internet Fijo en el hogar POR REGIÓN
*##########################################################################
preserve
* Filtrar solo hogares con internet fijo pagado
keep if P1 == 1

* Crear variables dummy para cada razón
gen educacion = (P6_1 == 1)
gen acceso_info = (P6_2 == 1)
gen comunicacion = (P6_3 == 1)
gen redes = (P6_4 == 1)
gen juegos = (P6_5 == 1)
gen entretenimiento = (P6_6 == 1)
gen negocios = (P6_7 == 1)
gen tramites = (P6_8 == 1)
gen telemedicina = (P6_9 == 1)
gen compras = (P6_10 == 1)
gen noticias = (P6_11 == 1)
gen trabajo = (P6_12 == 1)
gen nr = (P6_98 == 1)

* Crear variable de total de hogares con internet fijo (todos los que quedaron tras el filtro)
gen tiene_internet = 1

* Sumar hogares ponderados con cada razón, por región
collapse (sum) educacion acceso_info comunicacion redes juegos entretenimiento negocios tramites telemedicina compras noticias trabajo nr tiene_internet [pweight=FE_HOGAR], by(COD_REGION)

* Calcular porcentajes
gen pct_educacion = (educacion / tiene_internet)*100
gen pct_acceso_info = (acceso_info / tiene_internet)*100
gen pct_comunicacion = (comunicacion / tiene_internet)*100
gen pct_redes = (redes / tiene_internet)*100
gen pct_juegos = (juegos / tiene_internet)*100
gen pct_entretenimiento = (entretenimiento / tiene_internet)*100
gen pct_negocios = (negocios / tiene_internet) *100
gen pct_tramites = (tramites / tiene_internet)*100
gen pct_telemedicina = (telemedicina / tiene_internet)*100
gen pct_compras = (compras / tiene_internet)*100
gen pct_noticias = (noticias / tiene_internet)*100
gen pct_trabajo = (trabajo / tiene_internet)*100
gen pct_nr = (nr / tiene_internet)*100

* Mostrar resultados
browse COD_REGION pct_*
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
* Razones por las que tiene internet Fijo en el hogar POR REGIÓN
*##########################################################################

preserve
* Filtrar solo hogares con internet fijo pagado
keep if P5 == 1

* Crear variables dummy para cada razón
gen educacion = (P15_1 == 1)
gen acceso_info = (P15_2 == 2)
gen comunicacion = (P15_3 == 3)
gen conocer_gente = (P15_4 == 4)
gen juegos = (P15_5 == 5)
gen negocios = (P15_6 == 6)
gen trabajo = (P15_7 == 7)
gen tramites = (P15_8 == 8)
gen nr = (P15_9 == 99)

* Crear variable de total de hogares con internet fijo (todos los que quedaron tras el filtro)
gen tiene_internet = 1

* Sumar hogares ponderados con cada razón, por región
collapse (sum) educacion acceso_info comunicacion conocer_gente juegos negocios trabajo tramites nr tiene_internet[pweight=FACTOR_HOGAR], by(REGION)

* Calcular porcentajes
gen pct_educacion = (educacion / tiene_internet)*100
gen pct_acceso_info = (acceso_info / tiene_internet)*100
gen pct_comunicacion = (comunicacion / tiene_internet)*100
gen pct_conocer_gente = (conocer_gente / tiene_internet)*100
gen pct_juegos = (juegos / tiene_internet)*100
gen pct_negocios = (negocios / tiene_internet) *100
gen pct_trabajo = (trabajo / tiene_internet)*100
gen pct_tramites = (tramites / tiene_internet)*100
gen pct_nr = (nr / tiene_internet)*100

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
* Razones por las que tiene internet Fijo en el hogar POR REGIÓN
*##########################################################################

preserve
* Filtrar solo hogares con internet fijo pagado
keep if P5 == 1

* Crear variables dummy para cada razón
gen educacion = (p151 == 1)
gen acceso_info = (p152 == 1)
gen comunicacion = (p153 == 1)
gen conocer_gente = (p154 == 1)
gen juegos = (p155 == 1)
gen negocios = (p156 == 1)
gen trabajo = (p157 == 1)
gen tramites = (p158 == 1)
gen nr = (p159 == 1)

* Crear variable de total de hogares con internet fijo (todos los que quedaron tras el filtro)
gen tiene_internet = 1

* Sumar hogares ponderados con cada razón, por región
collapse (sum) educacion acceso_info comunicacion conocer_gente juegos negocios trabajo tramites nr tiene_internet[pweight=FACT_HOGAR], by(regionfinal)

* Calcular porcentajes
gen pct_educacion = (educacion / tiene_internet)*100
gen pct_acceso_info = (acceso_info / tiene_internet)*100
gen pct_comunicacion = (comunicacion / tiene_internet)*100
gen pct_conocer_gente = (conocer_gente / tiene_internet)*100
gen pct_juegos = (juegos / tiene_internet)*100
gen pct_negocios = (negocios / tiene_internet) *100
gen pct_trabajo = (trabajo / tiene_internet)*100
gen pct_tramites = (tramites / tiene_internet)*100
gen pct_nr = (nr / tiene_internet)*100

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

preserve
* Filtrar solo hogares con internet fijo pagado
keep if P5 == 1

* Crear variables dummy para cada razón
gen educacion = (P15A == 1)
gen acceso_info = (P15B == 1)
gen comunicacion = (P15C == 1)
gen conocer_gente = (P15D == 1)
gen juegos = (P15E == 1)
gen negocios = (P15F == 1)
gen trabajo = (P15G == 1)
gen tramites = (P15H == 1)

* Crear variable de total de hogares con internet fijo (todos los que quedaron tras el filtro)
gen tiene_internet = 1

* Sumar hogares ponderados con cada razón, por región
collapse (sum) educacion acceso_info comunicacion conocer_gente juegos negocios trabajo tramites tiene_internet[pweight=FACTOR], by(REGION)

* Calcular porcentajes
gen pct_educacion = (educacion / tiene_internet)*100
gen pct_acceso_info = (acceso_info / tiene_internet)*100
gen pct_comunicacion = (comunicacion / tiene_internet)*100
gen pct_conocer_gente = (conocer_gente / tiene_internet)*100
gen pct_juegos = (juegos / tiene_internet)*100
gen pct_negocios = (negocios / tiene_internet) *100
gen pct_trabajo = (trabajo / tiene_internet)*100
gen pct_tramites = (tramites / tiene_internet)*100

* Mostrar resultados
browse
restore
