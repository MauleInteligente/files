*Cargar base de datos de Becas adjudicadas por la Agencia nacional de Investigación y Desarrollo (AnID) desde 2015

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD17_Registro de becas adjudicadas por AnID\bd17_07_11_2024.dta"

*############################################################################################
* Titulados de becas de MAGISTER segun lugar de destino
*############################################################################################

preserve
* Filtrar solo los titulados (graduados) y que pertenezcan a magíster
keep if ESTADO_GRADUACION == "GRADUADO"
keep if NIVEL_BECA == "MAGISTER"

* Colapsar los datos para contar titulados por región de origen y país del programa
collapse (count) titulados = N, by(PAIS_PROGRAMA)
gsort PAIS_PROGRAMA

* navegar los datos en vista de tabla
browse
restore 

*############################################################################################
* Titulados de becas de DOCTORADO según lugar de destino
*############################################################################################
preserve
* Filtrar solo los titulados (graduados) y que pertenezcan a doctorado
keep if ESTADO_GRADUACION == "GRADUADO"
keep if NIVEL_BECA == "DOCTORADO"

* Colapsar los datos para contar titulados por región de origen y país del programa
collapse (count) titulados = N, by(PAIS_PROGRAMA)
gsort PAIS_PROGRAMA

* navegar los datos en vista de tabla
browse
restore 

*############################################################################################
* Titulados de becas de MAGISTER según país de destino y región de origen
*############################################################################################

preserve
* Filtrar solo los titulados (graduados) y que pertenezcan a magíster
keep if ESTADO_GRADUACION == "GRADUADO"
keep if NIVEL_BECA == "MAGISTER"

* Colapsar los datos para contar titulados por región de origen y país del programa
collapse (count) titulados = N, by(REGION_num PAIS_PROGRAMA)
gsort REGION_num PAIS_PROGRAMA

* navegar los datos en vista de tabla
browse
restore

*############################################################################################
* Titulados de becas de DOCTORADO según país de destino y región de origen
*############################################################################################

preserve
* Filtrar solo los titulados (graduados) y que pertenezcan a DOCTORADO
keep if ESTADO_GRADUACION == "GRADUADO"
keep if NIVEL_BECA == "DOCTORADO"

* Colapsar los datos para contar titulados por región de origen , año y país del programa
collapse (count) titulados = N, by(REGION_num PAIS_PROGRAMA)
gsort REGION_num PAIS_PROGRAMA

* navegar los datos en vista de tabla
browse
restore