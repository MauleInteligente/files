*#############################################
* BASE DE DATOS ENCUESTA CASEN 2022
*#############################################
use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD Original\Base de datos Casen 2022 STATA_18 marzo 2024.dta"

set more off
set dp comma
* Reenombrar los nombres de las regiones en la base de datos
label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota" 16 "Ñuble"
label values region region_lbl

*#########################################################
* Tasa de ocupación de los titulados universitarios
*#########################################################

* Definir diseño muestral
svyset varunit [pw=expr], psu(varunit) strata(varstrat) singleunit(certainty)

* Variable de ocupación, Crea una nueva variable llamada oc que indica si una persona está ocupada
gen oc = (activ == 1)

* Población en edad de trabajar (solo titulados universitarios, 11 = Profesional completo, 8 = Técnico nivel superior completo)
gen titulado = inlist(educ, 8, 11)

* Tasa de ocupación para titulados
gen toc_titulados = oc / titulado if titulado == 1
drop titulado

* Crear un archivo temporal para guardar resultados
cap postclose resultados //Cierra cualquier archivo de resultados que estuviera abierto para evitar errores.
postfile resultados str30 region mean_toc se_toc using resultados.dta, replace

* Calcular la tasa de ocupación por región
levelsof region, local(regiones)
foreach r of local regiones {
	*se usa para calcular media ponderada dentro de la subpoblación definida, Solo personas de 15 años o más, región especifica y educacion universitaria completa
    svy, subpop(if edad >= 15 & region == `r' & inlist(educ, 8, 11)): mean toc_titulados
	* Guarda los resultados en matrices
	* res = e(b): Media de la tasa de ocupación, se = e(V): Matriz de varianza, de la cual sacaremos el error estándar. 
    matrix res = e(b)
    matrix se = e(V)
	
    * Calcula la tasa de ocupación solo para titulados y en cada región (region == r'`)
    local nombre: label region `r'
	* Guarda en el archivo temporal
    post resultados ("`nombre'") (res[1,1]) (sqrt(se[1,1]))
* Cierra el bucle después de recorrer todas las regiones.
}
*Guardar y mostrar resultados
postclose resultados

* Mostrar la tabla
use resultados.dta, clear
list


*#############################################
* BASE DE DATOS ENCUESTA CASEN 2017
*#############################################

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD Original\Casen 2017.dta"
 
* Reenombrar los nombres de las regiones en la base de datos
label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota" 16 "Ñuble"
label values region region_lbl

set more off
set dp comma

*#########################################################
* Tasa de ocupación de los titulados universitarios
*#########################################################

* Definir diseño muestral
svyset varunit [pw=expr], psu(varunit) strata(varstrat) singleunit(certainty)

* Variable de ocupación, Crea una nueva variable llamada oc que indica si una persona está ocupada
gen oc = (activ == 1)

* Población en edad de trabajar (solo titulados universitarios, 11 = Profesional completo, 8 = Técnico nivel superior completo)
gen titulado = inlist(educ, 8, 11)

* Tasa de ocupación para titulados
gen toc_titulados = oc / titulado if titulado == 1
drop titulado

* Crear un archivo temporal para guardar resultados
cap postclose resultados //Cierra cualquier archivo de resultados que estuviera abierto para evitar errores.
postfile resultados str30 region mean_toc se_toc using resultados.dta, replace

* Calcular la tasa de ocupación por región
levelsof region, local(regiones)
foreach r of local regiones {
	*se usa para calcular media ponderada dentro de la subpoblación definida, Solo personas de 15 años o más, región especifica y educacion universitaria completa
    svy, subpop(if edad >= 15 & region == `r' & inlist(educ, 8, 11)): mean toc_titulados
	* Guarda los resultados en matrices
	* res = e(b): Media de la tasa de ocupación, se = e(V): Matriz de varianza, de la cual sacaremos el error estándar. 
    matrix res = e(b)
    matrix se = e(V)
	
    * Calcula la tasa de ocupación solo para titulados y en cada región (region == r'`)
    local nombre: label region `r'
	* Guarda en el archivo temporal
    post resultados ("`nombre'") (res[1,1]) (sqrt(se[1,1]))
* Cierra el bucle después de recorrer todas las regiones.
}
*Guardar y mostrar resultados
postclose resultados

* Mostrar la tabla
use resultados.dta, clear
list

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

*#########################################################
* Tasa de ocupación de los titulados universitarios
*#########################################################
preserve
* Definir diseño muestral
svyset varunit [pw=expr], psu(varunit) strata(varstrat) singleunit(certainty)

* Variable de ocupación, Crea una nueva variable llamada oc que indica si una persona está ocupada
gen oc = (activ == 1)

* Población en edad de trabajar (solo titulados universitarios, 11 = Profesional completo, 8 = Técnico nivel superior completo)
gen titulado = inlist(educ, 8, 11)

* Tasa de ocupación para titulados
gen toc_titulados = oc / titulado if titulado == 1
drop titulado

* Crear un archivo temporal para guardar resultados
cap postclose resultados //Cierra cualquier archivo de resultados que estuviera abierto para evitar errores.
postfile resultados str30 region mean_toc se_toc using resultados.dta, replace

* Calcular la tasa de ocupación por región
levelsof region, local(regiones)
foreach r of local regiones {
	*se usa para calcular media ponderada dentro de la subpoblación definida, Solo personas de 15 años o más, región especifica y educacion universitaria completa
    svy, subpop(if edad >= 15 & region == `r' & inlist(educ, 8, 11)): mean toc_titulados
	* Guarda los resultados en matrices
	* res = e(b): Media de la tasa de ocupación, se = e(V): Matriz de varianza, de la cual sacaremos el error estándar. 
    matrix res = e(b)
    matrix se = e(V)
	
    * Calcula la tasa de ocupación solo para titulados y en cada región (region == r'`)
    local nombre: label region `r'
	* Guarda en el archivo temporal
    post resultados ("`nombre'") (res[1,1]) (sqrt(se[1,1]))
* Cierra el bucle después de recorrer todas las regiones.
}
*Guardar y mostrar resultados
postclose resultados

* Mostrar la tabla
use resultados.dta, clear
list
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

*#########################################################
* Tasa de ocupación de los titulados universitarios
*#########################################################
preserve
* Definir diseño muestral
svyset varunit [pw=expr], psu(varunit) strata(varstrat) singleunit(certainty)

* Variable de ocupación, Crea una nueva variable llamada oc que indica si una persona está ocupada
gen oc = (activ == 1)

* Población en edad de trabajar (solo titulados universitarios, 11 = Profesional completo, 8 = Técnico nivel superior completo)
gen titulado = inlist(educ, 8, 11)

* Tasa de ocupación para titulados
gen toc_titulados = oc / titulado if titulado == 1
drop titulado

* Crear un archivo temporal para guardar resultados
cap postclose resultados //Cierra cualquier archivo de resultados que estuviera abierto para evitar errores.
postfile resultados str30 region mean_toc se_toc using resultados.dta, replace

* Calcular la tasa de ocupación por región
levelsof region, local(regiones)
foreach r of local regiones {
	*se usa para calcular media ponderada dentro de la subpoblación definida, Solo personas de 15 años o más, región especifica y educacion universitaria completa
    svy, subpop(if edad >= 15 & region == `r' & inlist(educ, 8, 11)): mean toc_titulados
	* Guarda los resultados en matrices
	* res = e(b): Media de la tasa de ocupación, se = e(V): Matriz de varianza, de la cual sacaremos el error estándar. 
    matrix res = e(b)
    matrix se = e(V)
	
    * Calcula la tasa de ocupación solo para titulados y en cada región (region == r'`)
    local nombre: label region `r'
	* Guarda en el archivo temporal
    post resultados ("`nombre'") (res[1,1]) (sqrt(se[1,1]))
* Cierra el bucle después de recorrer todas las regiones.
}
*Guardar y mostrar resultados
postclose resultados

* Mostrar la tabla
use resultados.dta, clear
list
restore