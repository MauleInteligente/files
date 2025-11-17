*Cargar base de datos de Becas adjudicadas por la Agencia Nacional de Investigación y Desarrollo (ANID) desde 2015

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD17_Registro de becas adjudicadas por AnID\bd17_07_11_2024.dta"
 
*############################################################################################
* Becas de MAGISTER según región de origen (GRADUADO Y NO GRADUADO)
*############################################################################################

preserve
* Filtrar los que pertenezcan a magíster
keep if NIVEL_BECA == "MAGISTER"

* Colapsar los datos para contar alumnos por región y año
collapse (count) N, by(REGION_num AGNO_FALLO)

* Reemplazar los valores vacíos por cero
replace N = 0 if missing(N)

* Cambiar el formato para mostrar los datos
reshape wide N, i(REGION_num) j(AGNO_FALLO)

browse
restore

*############################################################################################
* Becas de DOCTORADO según región de origen (GRADUADO Y NO GRADUADO)
*############################################################################################

preserve
* Filtrar los que pertenezcan a DOCTORADO
keep if NIVEL_BECA == "DOCTORADO"

* Colapsar los datos para contar alumnos por región y año
collapse (count) N, by(REGION_num AGNO_FALLO)

* Reemplazar los valores vacíos por cero
replace N = 0 if missing(N)

* Cambiar el formato para mostrar los datos
reshape wide N, i(REGION_num) j(AGNO_FALLO)

browse
restore

*############################################################################################
* Becas según región de origen (GRADUADO Y NO GRADUADO)
*############################################################################################

preserve
* Colapsar los datos para contar alumnos por región y año
collapse (count) N, by(REGION_num AGNO_FALLO)

* Reemplazar los valores vacíos por cero
replace N = 0 if missing(N)

* Cambiar el formato para mostrar los datos
reshape wide N, i(REGION_num) j(AGNO_FALLO)

browse
restore
