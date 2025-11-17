* CARGAR BASE DE DATOS DE TITULADOS DE EDUCACION SUPERIOR

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD37_Servicio de Información de Educación Superior (SIES)\BD37-2_Titulados en Educación Superior\BD37-2.dta"

*##################################################################################################
* Titulados en pregrado en Instituciones de Educación Superior
*##################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "Pregrado"
keep if nivelglobal == "Pregrado"

* Paso 2: Colapsar los titulados por región (Suma los titulados)
collapse (sum) totaltitulados, by(región año_num)
gsort año_num

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totaltitulados, i(región) j(año)
browse
restore

*##################################################################################################
* Titulados en CARRERAS TECNICAS en Instituciones de Educación Superior según región
*##################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Carreras Técnicas"

* Paso 2: Colapsar los titulados por región (Suma los titulados)
collapse (sum) totaltitulados, by(región año_num)
gsort año_num

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totaltitulados, i(región) j(año)
browse
restore

*##################################################################################################
* Titulados en CARRERAS PROFESIONALES en Instituciones de Educación Superior según región
*##################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Carreras Profesionales"

* Paso 2: Colapsar los titulados por región (Suma los titulados)
collapse (sum) totaltitulados, by(región año_num)
gsort año_num

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totaltitulados, i(región) j(año)
browse
restore

*##################################################################################################
* Titulados en MAGISTER en Instituciones de Educación Superior según región
*##################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Magister"

* Paso 2: Colapsar los titulados por región (Suma los titulados)
collapse (sum) totaltitulados, by(región año_num)
gsort año_num

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totaltitulados, i(región) j(año)
browse
restore

*##################################################################################################
* Titulados en DOCTORADO en Instituciones de Educación Superior según región
*##################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Doctorado"

* Paso 2: Colapsar los titulados por región (Suma los titulados)
collapse (sum) totaltitulados, by(región año_num)
gsort año_num

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totaltitulados, i(región) j(año)
browse
restore