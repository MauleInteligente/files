*###############################################
* BASE DE DATOS ENCUESTA CASEN 2022
*###############################################
use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD Original\Base de datos Casen 2022 STATA_18 marzo 2024.dta"

***********************************************************************************************
* COLOCAR ETIQUETAS A LA VARIABLE REGIÓN DE LA BASE DE DATOS
***********************************************************************************************

label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota" 16 "Ñuble"
label values region region_lbl

/*
DATOS variable "educ" de la Encuesta Casen 2022
-88	No sabe
0	Sin educación formal
1	Básica incompleta
2	Básica completa
3	Media humanista incompleta
4	Media técnica profesional incompleta
5	Media humanista completa
6	Media técnica profesional completa
7	Técnico nivel superior incompleta
8	Técnico nivel superior completo
9	Profesional incompleto
10	Posgrado incompleto
11	Profesional completo
12	Posgrado completo
*/

/* Agrupar la clasificacion de la variable educ de la casen en nuestras propias categorias, estas son:

NUEVA CLASIFICACIÓN: 
0. sin_educación = Sin educación formal + Básica incompleta 
1. básica = Básica completa + Media humanista incompleta + Media técnica profesional incompleta
2. media = Media humanista completa + Media técnica profesional completa + Técnico nivel superior incompleta + Profesional incompleto
3. técnico_superior =  Técnico nivel superior completa
4. profesional = Profesional completo + Posgrado incompleto 
5. posgrado = Posgrado completo */

*SIN EDUCACION
gen educ_propio=0 if educ==0 | educ==1 
*BASICA
replace educ_propio=1 if educ==2 | educ==3 | educ==4 
*MEDIA 
replace educ_propio=2 if educ==5 | educ==6 | educ==7 | educ==9 
*TECNICO SUPERIOR
replace educ_propio=3 if educ==8 
*PROFESIONAL
replace educ_propio=4 if educ==10 | educ==11
*POSTGRADO
replace educ_propio=5 if educ==12
*NO SABE
replace educ_propio=88 if educ==-88

label values educ_propio educ_propios
label def educ_propios 0 "Sin educación formal" 1 "Básica" 2 "Educación media" 3 "Técnico superior" 4 "Profesional" 5 "Postgrado" 88 "No sabe",	modify
tab educ_propio

***********************************************************************************************
* Número total de personas adultas (25-64 años) por región por nivel educacional
***********************************************************************************************
preserve
* Filtrar la población entre (25-64 años)
keep if (edad>24 & edad<65)

* educ_propio --> Nivel de escolaridad con nuestra propia clasificación
collapse (count) id_persona [pweight = expr], by(region educ_propio)

* Cambiar la estructura de la visualización de los datos
reshape wide id_persona, i(region) j(educ_propio)
browse
restore

***********************************************************************************************
* Número total de personas adultas (25-64 años) por región
***********************************************************************************************
preserve
* Filtrar la población entre (25-64 años)
keep if (edad>24 & edad<65)

*contar las personas por región dentro de ese rango de edad
collapse (count) id_persona [pweight = expr], by(region)
browse
restore

*###############################################
* BASE DE DATOS ENCUESTA CASEN 2017
*###############################################

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD Original\Casen 2017.dta"

label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota" 16 "Ñuble"
label values region region_lbl

/*
DATOS variable "educ" de la Encuesta Casen 2017
0 'Sin Educ. Formal'
1 'Básica Incom.'
2 'Básica Compl.'
3 'M. Hum. Incompleta'
4 'M. Téc. Prof. Incompleta'
5 'M. Hum. Completa'
6 'M. Téc Completa'
7 'Técnico Nivel Superior Incompleta'
8 'Técnico Nivel Superior Completo'
9 'Profesional Incompleto'
10 'Postgrado Incompleto'
11 'Profesional Completo'
12 'Postgrado Completo'
99 'NS/NR' */

*########################################################################################################
* Agrupar la clasificacion de la variable educ de la casen en nuestras propias categorias, estas son:
*########################################################################################################
/*
NUEVA CLASIFICACIÓN: 
0. sin_educación = Sin educación formal + Básica incompleta 
1. básica = Básica completa + Media humanista incompleta + Media técnica profesional incompleta
2. media = Media humanista completa + Media técnica profesional completa + Técnico nivel superior incompleta + Profesional incompleto
3. técnico_superior =  Técnico nivel superior completa
4. profesional = Profesional completo + Posgrado incompleto 
5. posgrado = Posgrado completo
6. no sabe = NS/NR */

*SIN EDUCACION
gen educ_propio=0 if educ==0 | educ==1 
*BASICA
replace educ_propio=1 if educ==2 | educ==3 | educ==4 
*MEDIA 
replace educ_propio=2 if educ==5 | educ==6 | educ==7 | educ==9 
*TECNICO SUPERIOR
replace educ_propio=3 if educ==8 
*PROFESIONAL
replace educ_propio=4 if educ==10 | educ==11
*POSTGRADO
replace educ_propio=5 if educ==12
*NO SABE
replace educ_propio=88 if educ==99

label values educ_propio educ_propios
label def educ_propios 0 "Sin educación formal" 1 "Básica" 2 "Educación media" 3 "Técnico superior" 4 "Profesional" 5 "Postgrado" 88 "No sabe",	modify
tab educ_propio


*#################################################################################
* Número total de personas adultas (25-64 años) por región por nivel educacional
*#################################################################################
preserve
* Filtrar la población entre (25-64 años)
keep if (edad>24 & edad<65)

* educ_propio --> Nivel de escolaridad con nuestra propia clasificación
collapse (count) id_vivienda [pweight = expr], by(region educ_propio)

* Cambiar la estructura de la visualización de los datos
reshape wide id_vivienda, i(region) j(educ_propio)
browse
restore


*#################################################################################
* Número total de personas adultas (25-64 años) por región
*#################################################################################
preserve
* Filtrar la población entre (25-64 años)
keep if (edad>24 & edad<65)

*contar las personas por región dentro de ese rango de edad
collapse (count) id_vivienda [pweight = expr], by(region)
browse
restore

*###############################################
* BASE DE DATOS ENCUESTA CASEN 2015
*###############################################

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD Original\Casen 2015.dta"

label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota"
label values region region_lbl

/* DATOS variable "educ" de la Encuesta Casen 2015
0 Sin Educ. Formal
1 Básica Incom.
2 Básica Compl.
3 M. Hum. Incompleta
4 M. Téc. Prof. Incompleta
5 M. Hum. Completa
6 M. Téc Completa
7 Técnico Nivel Superior Incompleta
8 Técnico Nivel Superior Completo
9 Profesional Incompleto
10 Postgrado Incompleto
11 Profesional Completo
12 Postgrado Completo
99 NS/NR
*/

*########################################################################################################
* Agrupar la clasificacion de la variable educ de la casen en nuestras propias categorias, estas son:
*########################################################################################################
/* NUEVA CLASIFICACIÓN: 
0. sin_educación = Sin educación formal + Básica incompleta 
1. básica = Básica completa + Media humanista incompleta + Media técnica profesional incompleta
2. media = Media humanista completa + Media técnica profesional completa + Técnico nivel superior incompleta + Profesional incompleto
3. técnico_superior =  Técnico nivel superior completa
4. profesional = Profesional completo + Posgrado incompleto 
5. posgrado = Posgrado completo */

*SIN EDUCACION
gen educ_propio=0 if educ==0 | educ==1 
*BASICA
replace educ_propio=1 if educ==2 | educ==3 | educ==4 
*MEDIA 
replace educ_propio=2 if educ==5 | educ==6 | educ==7 | educ==9 
*TECNICO SUPERIOR
replace educ_propio=3 if educ==8 
*PROFESIONAL
replace educ_propio=4 if educ==10 | educ==11
*POSTGRADO
replace educ_propio=5 if educ==12
*NO SABE
replace educ_propio=88 if educ==99

label values educ_propio educ_propios
label def educ_propios 0 "Sin educación formal" 1 "Básica" 2 "Educación media" 3 "Técnico superior" 4 "Profesional" 5 "Postgrado" 88 "No sabe",	modify
tab educ_propio

*#################################################################################
* Número total de personas adultas (25-64 años) por región por nivel educacional
*#################################################################################
preserve
* Filtrar la población entre (25-64 años)
keep if (edad>24 & edad<65)

* educ_propio --> Nivel de escolaridad con nuestra propia clasificación
collapse (count) id_vivienda [pweight = expr], by(region educ_propio)

* Cambiar la estructura de la visualización de los datos
reshape wide id_vivienda, i(region) j(educ_propio)
browse
restore

*#################################################################################
* Número total de personas adultas (25-64 años) por región
*#################################################################################
preserve
* Filtrar la población entre (25-64 años)
keep if (edad>24 & edad<65)

*contar las personas por región dentro de ese rango de edad
collapse (count) id_vivienda [pweight = expr], by(region)
browse
restore

*###############################################
* BASE DE DATOS ENCUESTA CASEN 2013
*###############################################

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD Original\casen_2013_mn_b_principal.dta"

label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota"
label values region region_lbl

/* DATOS variable "educ" de la Encuesta Casen 2013
0 Sin Educ. Formal 
1 Básica Incom. 
2 Básica Compl. 
3 M. Hum. Incompleta 
4 M. Téc. Prof. Incompleta 
5 M. Hum. Completa 
6 M. Téc Completa
7 Técnico Nivel Superior Incompleta 
8 Técnico Nivel Superior Completo
9 Profesional Incompleto
10 Postgrado Incompleto 
11 Profesional Completo 
12 Postgrado Completo
99 NS/NR */

*########################################################################################################
* Agrupar la clasificacion de la variable educ de la casen en nuestras propias categorias, estas son:
*########################################################################################################
/* NUEVA CLASIFICACIÓN: 
0. sin_educación = Sin educación formal + Básica incompleta 
1. básica = Básica completa + Media humanista incompleta + Media técnica profesional incompleta
2. media = Media humanista completa + Media técnica profesional completa + Técnico nivel superior incompleta + Profesional incompleto
3. técnico_superior =  Técnico nivel superior completa
4. profesional = Profesional completo + Posgrado incompleto 
5. posgrado = Posgrado completo */

*SIN EDUCACION
gen educ_propio=0 if educ==0 | educ==1 
*BASICA
replace educ_propio=1 if educ==2 | educ==3 | educ==4 
*MEDIA 
replace educ_propio=2 if educ==5 | educ==6 | educ==7 | educ==9 
*TECNICO SUPERIOR
replace educ_propio=3 if educ==8 
*PROFESIONAL
replace educ_propio=4 if educ==10 | educ==11
*POSTGRADO
replace educ_propio=5 if educ==12
*NO SABE
replace educ_propio=88 if educ==99

label values educ_propio educ_propios
label def educ_propios 0 "Sin educación formal" 1 "Básica" 2 "Educación media" 3 "Técnico superior" 4 "Profesional" 5 "Postgrado" 88 "No sabe",	modify
tab educ_propio

*#################################################################################
* Número total de personas adultas (25-64 años) por región por nivel educacional
*#################################################################################
preserve
* Filtrar la población entre (25-64 años)
keep if (edad>24 & edad<65)

* educ_propio --> Nivel de escolaridad con nuestra propia clasificación
collapse (count) folio [pweight = expr], by(region educ_propio)

* Cambiar la estructura de la visualización de los datos
reshape wide folio, i(region) j(educ_propio)
browse
restore

*#################################################################################
* Número total de personas adultas (25-64 años) por región
*#################################################################################
preserve
* Filtrar la población entre (25-64 años)
keep if (edad>24 & edad<65)

*contar las personas por región dentro de ese rango de edad
collapse (count) folio [pweight = expr], by(region)
browse
restore