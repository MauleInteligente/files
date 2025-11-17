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
* Porcentaje de empleados con formación de alto nivel (magister y doctorado) en el sector privado
***********************************************************************************************

*############################################################
* PERSONAS OCUPADOS CON DOCTORADO Y MAGISTER POR REGION
*############################################################
* e6c_completo = ¿Completó el nivel anteriormente declarado?
* e6a_no_asiste = ¿Cuál es el nivel educacional más alto al cual asistió?
* o15. En su trabajo o negocio principal, ¿trabaja como?

preserve
keep if e6a_no_asiste == 14 | e6a_no_asiste == 15 
* Filtrar los que han completado la escolaridad y que esten ocupados en el sector privado
keep if e6c_completo == 1 & activ == 1 & o15==5

* educ --> Nivel de escolaridad
collapse (count) id_persona [pweight = expr], by(region e6a_no_asiste)

* Cambiar la estructura de la visualización de los datos
reshape wide id_persona, i(region) j(e6a_no_asiste)
browse
restore

*#################################################
* PERSONAS OCUPADAS DEL SECTOR PRIVADO POR REGION
*#################################################
preserve
* Filtrar los ocupados sel sector privado sin importar nivel de escolaridad
keep if activ == 1 & o15==5

* Se collapsa las suma los ocupados por el factor de expansión por región
collapse (sum) activ [pweight=expr], by(region)
browse
restore

*#################################################
* PERSONAS OCUPADAS POR REGION
*#################################################
preserve
* Filtrar los ocupados
keep if activ == 1

* Se collapsa las suma los ocupados por el factor de expansión por región
collapse (sum) activ [pweight=expr], by(region)
restore