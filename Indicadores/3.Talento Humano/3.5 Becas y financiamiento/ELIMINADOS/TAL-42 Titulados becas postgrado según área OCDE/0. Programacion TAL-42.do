*Cargar base de datos de Becas adjudicadas por la Agencia Nacional de Investigación y Desarrollo (ANID) desde 2015

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD17_Registro de becas adjudicadas por AnID\bd17_07_11_2024.dta"

*############################################################################################
* Titulados de becas de magíster según área del conocimiento
*############################################################################################

preserve
* Filtrar solo los titulados y que pertenezcan a magíster
keep if ESTADO_GRADUACION == "GRADUADO"
keep if NIVEL_BECA == "MAGISTER"

* Colapsar los datos para contar titulados por región
collapse (count) titulados = N, by(REGION_num ocde)
gsort REGION_num ocde  

* Cambiar el formato para mostrar los resultados
reshape wide titulados, i(REGION_num) j(ocde)

* Navegar los datos en vista de tabla
browse
restore

*############################################################################################
* Titulados de becas de doctorado según área del conocimiento
*############################################################################################

preserve
* Filtrar solo los titulados y que pertenezcan a doctorado
keep if ESTADO_GRADUACION == "GRADUADO"
keep if NIVEL_BECA == "DOCTORADO"

* Colapsar los datos para contar titulados por región y año
collapse (count) titulados = N, by(REGION_num ocde)
gsort REGION_num ocde  

* Cambiar el formato para mostrar los resultados
reshape wide titulados, i(REGION_num) j(ocde)

* Navegar los datos en vista de tabla
browse
restore

