*ABRIR LA BASE DE DATOS DE MATRICULA DE EDUCACION SUPERIOR

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD37_Servicio de Información de Educación Superior (SIES)\BD37-1_Matriculados en Educación Superior\bd37-1.dta"

*############################################################################################
* Matrícula MAGISTER en universidades según campos de educación UNESCO según región
*############################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Magister"

* Paso 2: Colapsar las matrículas por CAMPOS DE EDUCACIÓN y por región
collapse (sum) totalmatriculados, by(región añoNumero cinef2013área_num)

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región añoNumero) j(cinef2013área_num)

* Explorar los resultados
browse
restore

*############################################################################################
* Matrícula DOCTORADO en universidades según campos de educación UNESCO según región
*############################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Doctorado"

* Paso 2: Colapsar las matrículas por CAMPOS DE EDUCACIÓN y por región
collapse (sum) totalmatriculados, by(región añoNumero cinef2013área_num)

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región añoNumero) j(cinef2013área_num)

* Explorar los resultados
browse
restore


*############################################################################################
* Matrícula postgrado en universidades según campos de educación UNESCO según región
*############################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel
keep if nivelglobal == "Postgrado"

* Paso 2: Colapsar las matrículas por CAMPOS DE EDUCACIÓN y por región
collapse (sum) totalmatriculados, by(región añoNumero cinef2013área_num)

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región añoNumero) j(cinef2013área_num)

* Explorar los resultados
browse
restore

*############################################################################################
* Matrícula Postgrado en universidades según campos de educación UNESCO a NIVEL NACIONAL
*############################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel
keep if nivelglobal == "Postgrado"

* Paso 2: Colapsar las matrículas por CAMPOS DE EDUCACIÓN
collapse (sum) totalmatriculados, by(añoNumero cinef2013área_num)

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(añoNumero) j(cinef2013área_num)

* Explorar los resultados
browse
restore