*ABRIR LA BASE DE DATOS DE MATRICULA DE EDUCACION SUPERIOR

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD37_Servicio de Información de Educación Superior (SIES)\BD37-1_Matriculados en Educación Superior\bd37-1.dta"

*####################################################################################################
* Matrícula en educación superior en universidades por región (DESAGREGADO POR NIVELES DE FORMACIÓN)
*########################################################################################################
preserve
* Paso 1: Colapsar los matriculados por región, nivel de formación y año
collapse (sum) totalmatriculados, by(región carreraclasificaciónnivel2_num añoNumero)

* Paso 2: Cambiar la estructura a formato wide para que las áreas de formación sean columnas
reshape wide totalmatriculados, i(región añoNumero) j(carreraclasificaciónnivel2_num)

* Paso 3: Reemplazar los valores vacíos por cero
foreach var of varlist totalmatriculados* {
    replace `var' = 0 if missing(`var')
}
* Paso 4: Mostrar los resultados en formato de tabla
sort añoNumero
browse
restore

*############################################################################################
* Matrícula en educación superior a nivel Nacional
*############################################################################################
preserve
* Paso 1: Colapsar los matriculados por nivel de formación y año
collapse (sum) totalmatriculados, by(carreraclasificaciónnivel2_num añoNumero)

* Paso 2: Cambiar la estructura a formato wide para que las áreas de formación sean columnas
reshape wide totalmatriculados, i(añoNumero) j(carreraclasificaciónnivel2_num)

* Paso 3: Reemplazar los valores vacíos por cero
foreach var of varlist totalmatriculados* {
    replace `var' = 0 if missing(`var')
}
* Paso 4: Mostrar los resultados en formato de tabla
sort añoNumero
browse
restore


*################################################################################
* PROGRAMACION EN STATA PERO MAS ESPECÍFICA DESAGREGADA POR NIVEL DE FORMACIÓN
*################################################################################

*##########################################
* Matrícula de FORMACIÓN TECNICA
*#########################################
preserve
keep if carreraclasificaciónnivel2 == "Carreras Técnicas"

* Paso 1: Colapsar los matriculados por región, nivel de formación y año
collapse (sum) totalmatriculados, by(región  añoNumero)

* Paso 3: Reemplazar los valores vacíos por cero
foreach var of varlist totalmatriculados* {
    replace `var' = 0 if missing(`var')
}
sort añoNumero región

* Paso 2: Cambiar la estructura a formato wide para que las áreas de formación sean columnas
reshape wide totalmatriculados, i(región) j(añoNumero)

browse
restore

*##########################################
* Matrícula de FORMACIÓN PROFESIONAL
*#########################################
preserve
keep if carreraclasificaciónnivel2 == "Carreras Profesionales"

* Paso 1: Colapsar los matriculados por región, nivel de formación y año
collapse (sum) totalmatriculados, by(región  añoNumero)

* Paso 3: Reemplazar los valores vacíos por cero
foreach var of varlist totalmatriculados* {
    replace `var' = 0 if missing(`var')
}
sort añoNumero región

* Paso 2: Cambiar la estructura a formato wide para que las áreas de formación sean columnas
reshape wide totalmatriculados, i(región) j(añoNumero)
browse
restore

*##########################################
* Matrícula de FORMACIÓN MAGISTER
*#########################################
preserve
keep if carreraclasificaciónnivel2 == "Magister"

* Paso 1: Colapsar los matriculados por región, nivel de formación y año
collapse (sum) totalmatriculados, by(región  añoNumero)

* Paso 3: Reemplazar los valores vacíos por cero
foreach var of varlist totalmatriculados* {
    replace `var' = 0 if missing(`var')
}
sort añoNumero región

* Paso 2: Cambiar la estructura a formato wide para que las áreas de formación sean columnas
reshape wide totalmatriculados, i(región) j(añoNumero)
browse
restore


*##########################################
* Matrícula de FORMACIÓN DOCTORADO
*#########################################
preserve
keep if carreraclasificaciónnivel2 == "Doctorado"

* Paso 1: Colapsar los matriculados por región, nivel de formación y año
collapse (sum) totalmatriculados, by(región  añoNumero)

* Paso 3: Reemplazar los valores vacíos por cero
foreach var of varlist totalmatriculados* {
    replace `var' = 0 if missing(`var')
}
sort añoNumero región

* Paso 2: Cambiar la estructura a formato wide para que las áreas de formación sean columnas
reshape wide totalmatriculados, i(región) j(añoNumero)
browse
restore
