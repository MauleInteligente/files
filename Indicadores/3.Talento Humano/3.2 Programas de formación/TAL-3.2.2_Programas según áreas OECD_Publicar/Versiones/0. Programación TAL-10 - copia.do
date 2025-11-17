
*LEER LA BASE DE DATOS DE BASE DE DATOS DE PROGRAMAS DE EDUCACION SUPERIOR
use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD2_Consejo Nacional de Educación\BD2-4_Indices Regional\bd2-4.dta"


*############################################################################################
*  TOTAL Programas PREGRADO según área del conocimiento y región
*############################################################################################
preserve
keep if nivelglobal == "Pregrado"
* Colapsar para sumar el número de programas área de la conocimiento  y año
collapse (sum) nprogramas, by( area_conocimiento año)

* Reemplazar los valores vacíos por cero
replace nprogramas = 0 if missing(nprogramas)

* Ordenar los datos
sort año area_conocimiento

* Reestructurar los datos
reshape wide nprogramas, i( año) j(area_conocimiento)
browse
restore

*############################################################################################
*  Programas TECNICOS en Instituciones de Educación Superior (IES) según área del conocimiento y región
*############################################################################################

preserve
keep if es_tecnico == 1
* Colapsar para sumar el número de programas por región, área de la conocimiento  y año
collapse (sum) nprogramas, by(region area_conocimiento año)

* Reemplazar los valores vacíos por cero
replace nprogramas = 0 if missing(nprogramas)

* Ordenar los datos
sort año region area_conocimiento

* Reestructurar los datos
reshape wide nprogramas, i(region año) j(area_conocimiento)
browse
restore

*############################################################################################
*  Programas PROFESIONAL en Instituciones de Educación Superior (IES) según área del conocimiento y región
*############################################################################################

preserve
keep if es_profesional == 1
* Colapsar para sumar el número de programas por región, área de la conocimiento  y año
collapse (sum) nprogramas, by(region area_conocimiento año)

* Reemplazar los valores vacíos por cero
replace nprogramas = 0 if missing(nprogramas)

* Ordenar los datos
sort año region area_conocimiento

* Reestructurar los datos
reshape wide nprogramas, i(region año) j(area_conocimiento)
browse
restore

*############################################################################################
*  TOTAL Programas POSTGRADO según área del conocimiento y región
*############################################################################################
preserve
keep if nivelglobal == "Postgrado"
* Colapsar para sumar el número de programas área de la conocimiento  y año
collapse (sum) nprogramas, by( area_conocimiento año)

* Reemplazar los valores vacíos por cero
replace nprogramas = 0 if missing(nprogramas)

* Ordenar los datos
sort año area_conocimiento

* Reestructurar los datos
reshape wide nprogramas, i( año) j(area_conocimiento)
browse
restore

*############################################################################################
*  Programas MAGISTER en Instituciones de Educación Superior (IES) según área del conocimiento y región
*############################################################################################

preserve
keep if es_magister == 1
* Colapsar para sumar el número de programas por región, área de la conocimiento  y año
collapse (sum) nprogramas, by(region area_conocimiento año)

* Reemplazar los valores vacíos por cero
replace nprogramas = 0 if missing(nprogramas)

* Ordenar los datos
sort año region area_conocimiento

* Reestructurar los datos
reshape wide nprogramas, i(region año) j(area_conocimiento)
browse
restore

*############################################################################################
*  Programas DOCTORADO en Instituciones de Educación Superior (IES) según área del conocimiento y región
*############################################################################################

preserve
keep if es_doctorado == 1
* Colapsar para sumar el número de programas por región, área de la conocimiento  y año
collapse (sum) nprogramas, by(region area_conocimiento año)

* Reemplazar los valores vacíos por cero
replace nprogramas = 0 if missing(nprogramas)

* Ordenar los datos
sort año region area_conocimiento

* Reestructurar los datos
reshape wide nprogramas, i(region año) j(area_conocimiento)
browse
restore
