*ABRIR LA BASE DE DATOS DE MATRICULA DE EDUCACION SUPERIOR
use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD37_Servicio de Información de Educación Superior (SIES)\BD37-1_Matriculados en Educación Superior\bd37-1.dta"

*#################################################################################################
* Matrícula magíster en universidades según áreas STEM
*#################################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel "Magister"
keep if carreraclasificaciónnivel1 == "Magister"

* Paso 2: Colapsar las matrículas por AREA STEM y por región (Suma las matrículas)
collapse (sum) totalmatriculados, by(región añoNumero area_stem_num)
sort región añoNumero area_stem_num

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región añoNumero) j(area_stem_num)
browse
restore

*#################################################################################################
* Matrícula DOCTORADO en universidades según áreas STEM según región
*#################################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel "Doctorado"
keep if carreraclasificaciónnivel1 == "Doctorado"
drop if area_stem == "No STEM"

* Paso 2: Colapsar las matrículas por AREA STEM y por región (Suma las matrículas)
collapse (sum) totalmatriculados, by(región añoNumero area_stem_num)
sort región añoNumero area_stem_num

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región añoNumero) j(area_stem_num)
browse
restore

*#################################################################################################
* Matrícula de magíster en universidades en programas STEM (sin desagregar por area STEM)
*#################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "Magister"
keep if carreraclasificaciónnivel1 == "Magister"
drop if area_stem == "No STEM"

* Paso 2: Colapsar las matrículas STEM y por región (Suma las matrículas)
collapse (sum) totalmatriculados, by(región añoNumero)

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

sort región añoNumero

* Paso 4: Mostrar los resultados en formato de tabla (Muestra los resultados en una tabla, separada por año y por región.)
reshape wide totalmatriculados, i(región) j(añoNumero)
browse
restore

*####################################################################################################
* Matrícula doctorado en universidades en programas STEM (sin desagregar por area STEM) según región
*####################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "Doctorado"
keep if carreraclasificaciónnivel1 == "Doctorado"
drop if area_stem == "No STEM"

* Paso 2: Colapsar las matrículas por región (Suma las matrículas)
collapse (sum) totalmatriculados, by(región añoNumero)
sort región añoNumero

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región) j(añoNumero)
browse
restore

*#################################################################################################
* Matrícula de magíster en universidades en programas NO STEM
*#################################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel "Magister"
keep if carreraclasificaciónnivel1 == "Magister"
keep if area_stem == "No STEM"

* Paso 2: Colapsar las matrículas por región (Suma las matrículas)
collapse (sum) totalmatriculados, by(región añoNumero)

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

sort región añoNumero

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región) j(añoNumero)
browse
restore

*#################################################################################################
* Matrícula de doctorado en programas NO STEM según región
*#################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "Doctorado"
keep if carreraclasificaciónnivel1 == "Doctorado"
keep if area_stem == "No STEM"

* Paso 2: Colapsar las matrículas por región (Suma las matrículas)
collapse (sum) totalmatriculados, by(región añoNumero)
sort región añoNumero

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región) j(añoNumero)
browse
restore

*#################################################################################################
* Matrícula magíster en universidades 
*#################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "Magister"
keep if carreraclasificaciónnivel1 == "Magister"

* Paso 2: Colapsar las matrículas por región (Suma las matrículas)
collapse (sum) totalmatriculados, by(región añoNumero)

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

sort región añoNumero totalmatriculados

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región) j(añoNumero)
browse
restore

*#################################################################################################
* Matrícula MAGISTER en universidades areas STEM (DESAGREGADO POR AREAS) NIVEL NACIONAL
*#################################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel "Magister"
keep if carreraclasificaciónnivel1 == "Magister"

* Paso 2: Colapsar las matrículas por AREA STEM
collapse (sum) totalmatriculados, by(añoNumero area_stem_num)
sort añoNumero area_stem_num

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

reshape wide totalmatriculados, i(añoNumero) j(area_stem_num)
browse
restore

*#################################################################################################
* Matrícula DOCTORADO en universidades areas STEM (DESAGREGADO POR AREAS) NIVEL NACIONAL
*#################################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel1 == "Doctorado"

* Paso 2: Colapsar las matrículas por AREA STEM
collapse (sum) totalmatriculados, by(añoNumero area_stem_num)
sort añoNumero area_stem_num

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

reshape wide totalmatriculados, i(añoNumero) j(area_stem_num)
browse
restore

*#################################################################################################
* Matrícula Doctorado en universidades 
*#################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "Doctorado"
keep if carreraclasificaciónnivel1 == "Doctorado"

* Paso 2: Colapsar las matrículas por región (Suma las matrículas)
collapse (sum) totalmatriculados, by(región añoNumero)
sort región añoNumero

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región) j(añoNumero)
browse
restore
