* CARGAR BASE DE DATOS DE TITULADOS DE EDUCACION SUPERIOR

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD37_Servicio de Información de Educación Superior (SIES)\BD37-2_Titulados en Educación Superior\BD37-2.dta"

*######################################################################################################
* Titulados en pregrado en Instituciones de Educación Superior según áreas STEM (sin desagregar areas)
*######################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "Pregrado"
keep if nivelglobal == "Pregrado"
drop if area_stem == "No STEM"

* Paso 2: Colapsar los titulados por AREA STEM y por región (Suma los titulados)
collapse (sum) totaltitulados, by(región año_num)

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)
gsort año_num región

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totaltitulados, i(región) j(año_num)
browse
restore

*######################################################################################################
* Titulados TECNICOS en Instituciones de Educación Superior según áreas STEM (sin desagregar areas)
*######################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Carreras Técnicas"
drop if area_stem == "No STEM"

* Paso 2: Colapsar los titulados por AREA STEM y por región (Suma los titulados)
collapse (sum) totaltitulados, by(región año_num)

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)
gsort año_num región

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totaltitulados, i(región) j(año_num)
browse
restore

*######################################################################################################
* Titulados PROFESIONALES en Instituciones de Educación Superior según áreas STEM (sin desagregar areas)
*######################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Carreras Profesionales"
drop if area_stem == "No STEM"

* Paso 2: Colapsar los titulados por AREA STEM y por región (Suma los titulados)
collapse (sum) totaltitulados, by(región año_num)

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)
gsort año_num región

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totaltitulados, i(región) j(año_num)
browse
restore


*##################################################################################################
* Titulados en pregrado en Instituciones de Educación Superior según áreas STEM (Desagregando areas)
*##################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "Pregrado"
keep if nivelglobal == "Pregrado"

* Paso 2: Colapsar los titulados por AREA STEM y por región (Suma los titulados)
collapse (sum) totaltitulados, by(región año_num area_stem_num)

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)
gsort año_num región

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totaltitulados, i(región año_num) j(area_stem_num)
browse
restore

*##################################################################################################
* Titulados TECNICOS en Instituciones de Educación Superior según áreas STEM (Desagregando areas)
*##################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Carreras Técnicas"

* Paso 2: Colapsar los titulados por AREA STEM y por región (Suma los titulados)
collapse (sum) totaltitulados, by(región año_num area_stem_num)

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)
gsort año_num región

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totaltitulados, i(región año_num) j(area_stem_num)
browse
restore


*##################################################################################################
* Titulados PROFESIONALES en Instituciones de Educación Superior según áreas STEM (Desagregando areas)
*##################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Carreras Profesionales"

* Paso 2: Colapsar los titulados por AREA STEM y por región (Suma los titulados)
collapse (sum) totaltitulados, by(región año_num area_stem_num)

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)
gsort año_num región

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totaltitulados, i(región año_num) j(area_stem_num)
browse
restore

*##################################################################################################
* Titulados en pregrado según áreas STEM (Desagregando areas) NIVEL NACIONAL
*##################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "Pregrado"
keep if nivelglobal == "Pregrado"

* Paso 2: Colapsar los titulados por AREA STEM
collapse (sum) totaltitulados, by(año_num area_stem_num)

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)
gsort año_num 

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totaltitulados, i(año_num) j(area_stem_num)
browse
restore


*##################################################################################################
* Total Titulados TECNICOS (STEM + NO STEM)
*##################################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Carreras Técnicas"

* Paso 2: Colapsar los titulados
collapse (sum) totaltitulados, by(región año_num)

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)
gsort año_num región

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totaltitulados, i(región) j(año_num)
browse
restore

*##################################################################################################
* Total Titulados PROFESIONALES (STEM + NO STEM)
*##################################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Carreras Profesionales"

* Paso 2: Colapsar los titulados
collapse (sum) totaltitulados, by(región año_num)

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)
gsort año_num región

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totaltitulados, i(región) j(año_num)
browse
restore

*##################################################################################################
* Total Titulados PREGRADO (STEM + NO STEM)
*##################################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel
keep if nivelglobal == "Pregrado"

* Paso 2: Colapsar los titulados
collapse (sum) totaltitulados, by(región año_num)

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)
gsort año_num región

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totaltitulados, i(región) j(año_num)
browse
restore