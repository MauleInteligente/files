********************************************************************
* BASE DE DATOS ENCUESTA CASEN
********************************************************************
use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD Original\Base de datos Casen 2022 STATA_18 marzo 2024.dta"

***********************************************************************************************
* COLOCAR ETIQUETAS A LA VARIABLE REGIÓN DE LA BASE DE DATOS
***********************************************************************************************

label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitan" 14 "Los Ríos" 15 "Arica y Parinacota" 16 "Ñuble"
label values region region_lbl

***********************************************************************************************
* Número de personas con doctorado trabajando por cada mil trabajadores en la región.
***********************************************************************************************

*#################################################
* PERSONAS CON DOCTORADO por región
*#################################################
* e6c_completo = ¿Completó el nivel anteriormente declarado?
* e6a_no_asiste = ¿Cuál es el nivel educacional más alto al cual asistió?

preserve
* Se crea una variable binaria (1 si la persona termino la carrera de doctorado
g doctor_titulado = e6a_no_asiste == 15 if e6c_completo == 1
tab doctor_titulado region

* Se collapsa las suma de los doctorados titulados los pesos por región
collapse (sum) doctor_titulado [pweight=expr], by(region)
restore

/***** OTRA FORMA DE CALCULAR NUMERO DE DOCTORES *****************
preserve
keep if e6a_no_asiste == 15 & e6c_completo == 1
* educ --> Nivel de escolaridad
collapse (count) id_persona [pweight = expr], by(region e6a_no_asiste)

* Cambiar la estructura de la visualización de los datos
reshape wide id_persona, i(region) j(e6a_no_asiste)
browse
restore */

*#################################################
* PERSONAS OCUPADAS POR REGION
*#################################################
preserve
* Filtrar los ocupados
keep if activ == 1

* Se collapsa las suma los ocupados por el factor de expansión por región
collapse (sum) activ [pweight=expr], by(region)
restore