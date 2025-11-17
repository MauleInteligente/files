*Cargar base de datos de Becas adjudicadas por la Agencia Nacional de Investigación y Desarrollo (ANID) desde 2015

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD17_Registro de becas adjudicadas por ANID\bd17.dta"
 
*############################################################################################
* Becas de magíster según género
*############################################################################################

preserve
* Filtrar los becados que pertenezcan a magíster
keep if NIVEL_BECA == "MAGISTER"

* Crear una variable que combine género y año para desagregar
gen genero_anio = SEXO + "_" + string(AGNO_FALLO)

* Colapsar los datos para contar alumnos por región, año y género
collapse (count) N, by(REGION_num genero_anio)

* Cambiar el formato para mostrar los datos
reshape wide N, i(REGION_num) j(genero_anio) string

* Navegar los datos en vista de tabla
browse
restore

*############################################################################################
* Becas de DOCTORADO según género
*############################################################################################

preserve
* Filtrar los becados que pertenezcan a DOCTORADO
keep if NIVEL_BECA == "DOCTORADO"

* Crear una variable que combine género y año para desagregar
gen genero_anio = SEXO + "_" + string(AGNO_FALLO)

* Colapsar los datos para contar alumnos por región, año y género
collapse (count) N, by(REGION_num genero_anio)

* Cambiar el formato para mostrar los datos
reshape wide N, i(REGION_num) j(genero_anio) string

* Navegar los datos en vista de tabla
browse
restore


*############################################################################################
* BECAS de magister y doctorado según género
*############################################################################################

preserve
* Filtrar por nivel de formacion
keep if NIVEL_BECA == "MAGISTER" | NIVEL_BECA == "DOCTORADO"

* Crear una variable que combine género y año para desagregar
gen genero_anio = SEXO + "_" + string(AGNO_FALLO)

* Colapsar los datos para contar titulados por región, año y género
collapse (count) titulados = N, by(REGION_num genero_anio)

* Cambiar el formato para mostrar género como supercolumnas y años como columnas
reshape wide titulados, i(REGION_num) j(genero_anio) string

* Navegar los datos en vista de tabla
browse
restore
