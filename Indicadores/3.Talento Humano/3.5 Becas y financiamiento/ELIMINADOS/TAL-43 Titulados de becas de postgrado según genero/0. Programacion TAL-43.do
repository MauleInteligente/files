*Cargar base de datos de Becas adjudicadas por la Agencia Nacional de Investigación y Desarrollo (ANID) desde 2015

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD17_Registro de becas adjudicadas por AnID\bd17_07_11_2024.dta"

*############################################################################################
* Titulados de becas de magíster según género
*############################################################################################

preserve
* Filtrar solo los titulados (graduados) y que pertenezcan a magíster
keep if ESTADO_GRADUACION == "GRADUADO"
keep if NIVEL_BECA == "MAGISTER"

* Colapsar los datos para contar titulados por región y género
collapse (count) titulados = N, by(REGION_num SEXO)

* Cambiar el formato para mostrar género como supercolumnas y años como columnas
reshape wide titulados, i(REGION_num) j(SEXO) string

* Navegar los datos en vista de tabla
browse
restore

*############################################################################################
* Titulados de becas de DOCTORADO según género
*############################################################################################

preserve
* Filtrar solo los titulados (graduados) y que pertenezcan a doctorado
keep if ESTADO_GRADUACION == "GRADUADO"
keep if NIVEL_BECA == "DOCTORADO"

* Colapsar los datos para contar titulados por región y género
collapse (count) titulados = N, by(REGION_num SEXO)

* Cambiar el formato para mostrar género como supercolumnas y años como columnas
reshape wide titulados, i(REGION_num) j(SEXO) string

* Navegar los datos en vista de tabla
browse
restore
