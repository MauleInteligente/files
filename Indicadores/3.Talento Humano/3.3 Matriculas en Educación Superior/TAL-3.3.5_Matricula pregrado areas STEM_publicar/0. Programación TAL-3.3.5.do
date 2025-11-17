*ABRIR LA BASE DE DATOS DE MATRICULA DE EDUCACION SUPERIOR

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD37_Servicio de Información de Educación Superior (SIES)\BD37-1_Matriculados en Educación Superior\bd37-1.dta"

*#################################################################################################
* Matrícula programas TECNICOS en universidades según áreas STEM
*#################################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Carreras Técnicas"
* Eliminar los programas que no son STEM
drop if area_stem == "No STEM"

* Paso 2: Colapsar las matrículas por región (Suma las matrículas)
collapse (sum) totalmatriculados, by(región añoNumero)
sort añoNumero región

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región) j(añoNumero)
browse
restore

*#################################################################################################
* Matrícula programas TECNICOS en universidades (STEM + NO STEM)
*#################################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Carreras Técnicas"

* Paso 2: Colapsar las matrículas por región (Suma las matrículas)
collapse (sum) totalmatriculados, by(región añoNumero)
sort añoNumero región

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región) j(añoNumero)
browse
restore


*#################################################################################################
* Matrícula programas PROFESIONALES en universidades según áreas STEM
*#################################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Carreras Profesionales"
* Eliminar los programas que no son STEM
drop if area_stem == "No STEM"

* Paso 2: Colapsar las matrículas por región (Suma las matrículas)
collapse (sum) totalmatriculados, by(región añoNumero)
sort añoNumero región

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región) j(añoNumero)
browse
restore

*#################################################################################################
* Matrícula programas PROFESIONALES en universidades (STEM + NO STEM)
*#################################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Carreras Profesionales"

* Paso 2: Colapsar las matrículas por región (Suma las matrículas)
collapse (sum) totalmatriculados, by(región añoNumero)
sort añoNumero región

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región) j(añoNumero)
browse
restore

*#################################################################################################
* Matrícula pregrado en universidades según áreas STEM
*#################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "Pregrado"
keep if nivelglobal == "Pregrado"
drop if area_stem == "No STEM"

* Paso 2: Colapsar las matrículas por AREA STEM y por región (Suma las matrículas)
collapse (sum) totalmatriculados, by(región añoNumero)
sort añoNumero región

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región) j(añoNumero)
browse
restore

*#################################################################################################
* Matrícula pregrado en universidades que no sean STEM
*#################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "Pregrado"
keep if nivelglobal == "Pregrado"
keep if area_stem == "No STEM"

* Paso 2: Colapsar las matrículas por AREA STEM y por región (Suma las matrículas)
collapse (sum) totalmatriculados, by(región añoNumero)
sort añoNumero región

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región) j(añoNumero)
browse
restore

*#################################################################################################
* Matrícula pregrado en universidades a nivel nacional
*#################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "Pregrado"
keep if nivelglobal == "Pregrado"

* Paso 2: Colapsar las matrículas
collapse (sum) totalmatriculados, by(añoNumero)
sort añoNumero

* Cambiar el formato para mostrar números completos
format totalmatriculados %15.0f

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)
browse
restore


*#################################################################################################
* Matrícula pregrado en universidades en carreras STEM (desagregar areas)
*#################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "Pregrado"
keep if nivelglobal == "Pregrado"
drop if area_stem == "No STEM"

* Paso 2: Colapsar las matrículas por AREA STEM y por región (Suma las matrículas)
collapse (sum) totalmatriculados, by(región añoNumero area_stem_num)
sort añoNumero región area_stem_num

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región añoNumero) j(area_stem_num)
browse
restore

*#################################################################################################
* Matrícula TECNICO en universidades en carreras STEM (desagregar areas)
*#################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Carreras Técnicas"

* Paso 2: Colapsar las matrículas por AREA STEM y por región (Suma las matrículas)
collapse (sum) totalmatriculados, by(región añoNumero area_stem_num)
sort añoNumero región area_stem_num

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región añoNumero) j(area_stem_num)
browse
restore

*#################################################################################################
* Matrícula PROFESIONAL en universidades en carreras STEM (desagregar areas)
*#################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Carreras Profesionales"


* Paso 2: Colapsar las matrículas por AREA STEM y por región (Suma las matrículas)
collapse (sum) totalmatriculados, by(región añoNumero area_stem_num)
sort añoNumero región area_stem_num

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región añoNumero) j(area_stem_num)
browse
restore
