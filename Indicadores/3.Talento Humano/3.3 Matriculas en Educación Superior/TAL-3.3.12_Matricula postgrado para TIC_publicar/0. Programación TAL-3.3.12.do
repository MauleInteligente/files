*ABRIR LA BASE DE DATOS DE MATRICULA DE EDUCACION SUPERIOR

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD37_Servicio de Información de Educación Superior (SIES)\BD37-1_Matriculados en Educación Superior\bd37-1.dta"

*#################################################################################################
* Matrícula postgrado en universidades para TIC  (magister+doctorado)
*#################################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel "Magister" y "Doctorado"
keep if carreraclasificaciónnivel1 == "Magister" | carreraclasificaciónnivel1 == "Doctorado"

* Paso 2: Filtrar y dejar solo las carreras pertenecientes a TIC
keep if cinef2013área == "Tecnología de la Información y la Comunicación (TIC)"

* Paso 2: Colapsar las matrículas por año y por región (Suma las matrículas)
collapse (sum) totalmatriculados, by(región añoNumero)
sort añoNumero región
* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
browse
restore


*#################################################################################################
* Matrícula postgrado en universidades para TIC (Desagregado por magister y doctorado)
*#################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "Magister" y "Doctorado"
keep if carreraclasificaciónnivel1 == "Magister" | carreraclasificaciónnivel1 == "Doctorado"

* Paso 2: Filtrar y dejar solo las carreras pertenecientes a TIC
keep if cinef2013área == "Tecnología de la Información y la Comunicación (TIC)"

* Paso 3: Colapsar las matrículas por año, región y nivel (Suma las matrículas)
collapse (sum) totalmatriculados, by(región añoNumero carreraclasificaciónnivel1)
sort añoNumero región
* Paso 4: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 5: Cambiar el formato de los datos usando reshape para que "Magister" y "Doctorado" aparezcan como columnas
reshape wide totalmatriculados, i(región añoNumero) j(carreraclasificaciónnivel1) string

* Paso 6: Examinar los resultados en formato de tabla
browse
restore

*#################################################################################################
* VERSION 2: Matrícula MAGISTER en universidades para TIC
*#################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "Magister"
keep if carreraclasificaciónnivel1 == "Magister"

* Paso 2: Filtrar y dejar solo las carreras pertenecientes a TIC
keep if cinef2013área == "Tecnología de la Información y la Comunicación (TIC)"

* Paso 3: Colapsar las matrículas por año, región y nivel (Suma las matrículas)
collapse (sum) totalmatriculados, by(región añoNumero)
sort añoNumero región

* Paso 4: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 5: Cambiar el formato de los datos
reshape wide totalmatriculados, i(región) j(añoNumero)
browse
restore

*#################################################################################################
* VERSION 2: Matrícula DOCTORADO en universidades para TIC
*#################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "Doctorado"
keep if carreraclasificaciónnivel1 == "Doctorado"

* Paso 2: Filtrar y dejar solo las carreras pertenecientes a TIC
keep if cinef2013área == "Tecnología de la Información y la Comunicación (TIC)"

* Paso 3: Colapsar las matrículas por año, región y nivel (Suma las matrículas)
collapse (sum) totalmatriculados, by(región añoNumero)
sort añoNumero región

* Paso 4: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 5: Cambiar el formato de los datos
reshape wide totalmatriculados, i(región) j(añoNumero)
browse
restore



*#################################################################################################
* Matrícula postgrado en universidades para TIC (Desagregado por magister y doctorado) a NIVEL NACIONAL
*#################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "Magister" y "Doctorado"
keep if carreraclasificaciónnivel1 == "Magister" | carreraclasificaciónnivel1 == "Doctorado"

* Paso 2: Filtrar y dejar solo las carreras pertenecientes a TIC
keep if cinef2013área == "Tecnología de la Información y la Comunicación (TIC)"

* Paso 3: Colapsar las matrículas por año
collapse (sum) totalmatriculados, by(añoNumero carreraclasificaciónnivel1)
sort añoNumero

* Paso 4: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 5: Cambiar el formato de los datos usando reshape para que "Magister" y "Doctorado" aparezcan como columnas
reshape wide totalmatriculados, i(añoNumero) j(carreraclasificaciónnivel1) string

* Paso 6: Examinar los resultados en formato de tabla
browse
restore
