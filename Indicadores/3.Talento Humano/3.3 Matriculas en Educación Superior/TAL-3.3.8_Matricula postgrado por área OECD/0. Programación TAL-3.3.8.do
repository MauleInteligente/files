*ABRIR LA BASE DE DATOS DE MATRICULA DE EDUCACION SUPERIOR

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD37_Servicio de Información de Educación Superior (SIES)\BD37-1_Matriculados en Educación Superior\bd37-1.dta"

*#################################################################################################
* Matrícula MAGISTER en universidades según Campos de Investigación y Desarrollo (OCDE) según región
*#################################################################################################

preserve
keep if carreraclasificaciónnivel1 == "Magister"

* Paso 2: Colapsar las matrículas por región
collapse (sum) totalmatriculados, by(región añoNumero area_conocimiento)

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región año) j(area_conocimiento)
browse
restore


*#################################################################################################
* Matrícula DOCTORADO en universidades según Campos de Investigación y Desarrollo (OCDE) según región
*#################################################################################################

preserve
keep if carreraclasificaciónnivel1 == "Doctorado"

* Paso 2: Colapsar las matrículas por región
collapse (sum) totalmatriculados, by(región añoNumero area_conocimiento)

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región año) j(area_conocimiento)
browse
restore


*#################################################################################################
* Matrícula MAGISTER en universidades según Campos de Investigación y Desarrollo (OCDE) a nivel nacional
*#################################################################################################

preserve
keep if carreraclasificaciónnivel1 == "Magister"

* Paso 2: Colapsar las matrículas
collapse (sum) totalmatriculados, by(añoNumero area_conocimiento)
sort añoNumero

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(año) j(area_conocimiento)
browse
restore

*#################################################################################################
* Matrícula DOCTORADO en universidades según Campos de Investigación y Desarrollo (OCDE) a nivel nacional
*#################################################################################################

preserve
keep if carreraclasificaciónnivel1 == "Doctorado"

* Paso 2: Colapsar las matrículas
collapse (sum) totalmatriculados, by(añoNumero area_conocimiento)
sort añoNumero

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(año) j(area_conocimiento)
browse
restore

