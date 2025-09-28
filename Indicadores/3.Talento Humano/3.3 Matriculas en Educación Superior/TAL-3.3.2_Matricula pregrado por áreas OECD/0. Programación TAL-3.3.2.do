*ABRIR LA BASE DE DATOS DE MATRICULA DE EDUCACION SUPERIOR

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD37_Servicio de Información de Educación Superior (SIES)\BD37-1_Matriculados en Educación Superior\bd37-1.dta"

*############################################################################################
* Matrícula carreras TECNICAS en universidades según Campos de Investigación y Desarrollo (OCDE) por Región
*############################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Carreras Técnicas"

* Paso 2: Colapsar las matrículas
collapse (sum) totalmatriculados, by(región añoNumero area_conocimiento)

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región año) j(area_conocimiento)
browse
restore

*############################################################################################
* Matrícula carreras PROFESIONALES en universidades según Campos de Investigación y Desarrollo (OCDE) por Región
*############################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Carreras Profesionales"

* Paso 2: Colapsar las matrículas
collapse (sum) totalmatriculados, by(región añoNumero area_conocimiento)

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región año) j(area_conocimiento)
browse
restore

*############################################################################################
* Matrícula de pregrado en universidades según Campos de Investigación y Desarrollo (OCDE) por Región
*############################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if nivelglobal == "Pregrado"

* Paso 2: Colapsar las matrículas
collapse (sum) totalmatriculados, by(región añoNumero area_conocimiento)

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región año) j(area_conocimiento)
browse
restore

*############################################################################################
* Matrícula pregrado en universidades según Campos de Investigación y Desarrollo (OCDE) a NIVEL NACIONAL
*############################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if nivelglobal == "Pregrado"

* Paso 2: Colapsar las matrículas
collapse (sum) totalmatriculados, by(añoNumero area_conocimiento)

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(año) j(area_conocimiento)
browse
restore
