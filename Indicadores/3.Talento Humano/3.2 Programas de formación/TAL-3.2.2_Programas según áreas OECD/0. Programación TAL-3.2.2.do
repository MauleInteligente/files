
*LEER LA BASE DE DATOS DE BASE DE DATOS DE MATRICULA DE EDUCACION SUPERIOR

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD37_Servicio de Información de Educación Superior (SIES)\BD37-1_Matriculados en Educación Superior\bd37-1.dta"

*############################################################################################
*  TOTAL Programas PREGRADO según área del conocimiento y región
*############################################################################################
preserve
keep if nivelglobal == "Pregrado"
* Colapsar para sumar el número de programas área de la conocimiento  y año
collapse (count) nombrecarrera_num, by(región area_conocimiento añoNumero)

* Reemplazar los valores vacíos por cero
replace nombrecarrera_num = 0 if missing(nombrecarrera_num)

* Ordenar los datos
sort añoNumero región area_conocimiento

* Reestructurar los datos
reshape wide nombrecarrera_num, i(región añoNumero) j(area_conocimiento)
browse
restore


*############################################################################################
*  TOTAL Programas PREGRADO según área del conocimiento a nivel NACIONAL
*############################################################################################
preserve
keep if nivelglobal == "Pregrado"
* Colapsar para sumar el número de programas área de la conocimiento  y año
collapse (count) nombrecarrera_num, by(area_conocimiento añoNumero)

* Reemplazar los valores vacíos por cero
replace nombrecarrera_num = 0 if missing(nombrecarrera_num)

* Ordenar los datos
sort añoNumero area_conocimiento

* Reestructurar los datos
reshape wide nombrecarrera_num, i(añoNumero) j(area_conocimiento)
browse
restore


*############################################################################################
*  Programas TECNICOS en Instituciones de Educación Superior (IES) según área del conocimiento y región
*############################################################################################

preserve
keep if carreraclasificaciónnivel2 == "Carreras Técnicas"

* Colapsar para sumar el número de programas área de la conocimiento  y año
collapse (count) nombrecarrera_num, by(región area_conocimiento añoNumero)

* Reemplazar los valores vacíos por cero
replace nombrecarrera_num = 0 if missing(nombrecarrera_num)

* Ordenar los datos
sort añoNumero región area_conocimiento

* Reestructurar los datos
reshape wide nombrecarrera_num, i(región añoNumero) j(area_conocimiento)
browse
restore


*############################################################################################
*  Programas PROFESIONAL en Instituciones de Educación Superior (IES) según área del conocimiento y región
*############################################################################################


preserve
keep if carreraclasificaciónnivel2 == "Carreras Profesionales"

* Colapsar para sumar el número de programas área de la conocimiento  y año
collapse (count) nombrecarrera_num, by(región area_conocimiento añoNumero)

* Reemplazar los valores vacíos por cero
replace nombrecarrera_num = 0 if missing(nombrecarrera_num)

* Ordenar los datos
sort añoNumero región area_conocimiento

* Reestructurar los datos
reshape wide nombrecarrera_num, i(región añoNumero) j(area_conocimiento)
browse
restore

*############################################################################################
*  TOTAL Programas POSTGRADO según área del conocimiento y región
*############################################################################################
preserve
keep if nivelglobal == "Postgrado"
* Colapsar para sumar el número de programas área de la conocimiento  y año
collapse (count) nombrecarrera_num, by(región area_conocimiento añoNumero)

* Reemplazar los valores vacíos por cero
replace nombrecarrera_num = 0 if missing(nombrecarrera_num)

* Ordenar los datos
sort añoNumero región area_conocimiento

* Reestructurar los datos
reshape wide nombrecarrera_num, i(región añoNumero) j(area_conocimiento)
browse
restore


*############################################################################################
*  Programas MAGISTER en Instituciones de Educación Superior (IES) según área del conocimiento y región
*############################################################################################

preserve
keep if carreraclasificaciónnivel2 == "Magister"

* Colapsar para sumar el número de programas área de la conocimiento  y año
collapse (count) nombrecarrera_num, by(región area_conocimiento añoNumero)

* Reemplazar los valores vacíos por cero
replace nombrecarrera_num = 0 if missing(nombrecarrera_num)

* Ordenar los datos
sort añoNumero región area_conocimiento

* Reestructurar los datos
reshape wide nombrecarrera_num, i(región añoNumero) j(area_conocimiento)
browse
restore

*############################################################################################
*  Programas MAGISTER en Instituciones de Educación Superior (IES) según área del conocimiento nivel NACIONAL
*############################################################################################

preserve
keep if carreraclasificaciónnivel2 == "Magister"

* Colapsar para sumar el número de programas área de la conocimiento  y año
collapse (count) nombrecarrera_num, by(area_conocimiento añoNumero)

* Reemplazar los valores vacíos por cero
replace nombrecarrera_num = 0 if missing(nombrecarrera_num)

* Ordenar los datos
sort añoNumero area_conocimiento

* Reestructurar los datos
reshape wide nombrecarrera_num, i(añoNumero) j(area_conocimiento)
browse
restore


*############################################################################################
*  Programas DOCTORADO en Instituciones de Educación Superior (IES) según área del conocimiento y región
*############################################################################################

preserve
keep if carreraclasificaciónnivel2 == "Doctorado"

* Colapsar para sumar el número de programas área de la conocimiento  y año
collapse (count) nombrecarrera_num, by(región area_conocimiento añoNumero)

* Reemplazar los valores vacíos por cero
replace nombrecarrera_num = 0 if missing(nombrecarrera_num)

* Ordenar los datos
sort añoNumero región area_conocimiento

* Reestructurar los datos
reshape wide nombrecarrera_num, i(región añoNumero) j(area_conocimiento)
browse
restore

*############################################################################################
*  Programas DOCTORADO en Instituciones de Educación Superior (IES) según área del conocimiento nivel NACIONAL
*############################################################################################

preserve
keep if carreraclasificaciónnivel2 == "Doctorado"

* Colapsar para sumar el número de programas área de la conocimiento  y año
collapse (count) nombrecarrera_num, by(area_conocimiento añoNumero)

* Reemplazar los valores vacíos por cero
replace nombrecarrera_num = 0 if missing(nombrecarrera_num)

* Ordenar los datos
sort añoNumero area_conocimiento

* Reestructurar los datos
reshape wide nombrecarrera_num, i(añoNumero) j(area_conocimiento)
browse
restore
