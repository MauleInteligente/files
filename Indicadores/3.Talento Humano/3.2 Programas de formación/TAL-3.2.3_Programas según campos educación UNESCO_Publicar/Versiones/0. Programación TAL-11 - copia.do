*LEER LA BASE DE DATOS DE BASE DE DATOS DE PROGRAMAS DE EDUCACION SUPERIOR
use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD2_Consejo Nacional de Educación\BD2-4_Indices Regional\bd2-4.dta"


/* label list ocde2013_num
ocde2013_num:
           1 Administración de Empresas y Derecho
           2 Agricultura, Silvicultura, Pesca y Veterinaria
           3 Artes y Humanidades
           4 Ciencias Sociales, Periodismo e Información
           5 Ciencias naturales, matemáticas y estadística
           6 Educación
           7 Ingeniería, Industria y Construcción
           8 Salud y Bienestar
           9 Servicios
          10 Tecnología de la Información y la Comunicación (TIC)
*/

*################################################################################################
* Programas TECNICOS en Instituciones de Educación Superior (IES) según campos de educación UNESCO 
*################################################################################################

preserve
* Filtrar los programas tecnicos
keep if es_tecnico == 1

* Colapsar para sumar el número de programas por región, campos de educación y año
collapse (sum) nprogramas, by(region ocde2013_num año)

* Reemplazar los valores vacíos por cero
replace nprogramas = 0 if missing(nprogramas)

* Ordenar los datos
sort año region ocde2013_num

* Reestructurar los datos
reshape wide nprogramas, i(region año) j(ocde2013_num)
browse
restore

*################################################################################################
* Programas PROFESIONALES en Instituciones de Educación Superior (IES) según campos de educación UNESCO 
*################################################################################################

preserve
* Filtrar los programas profesionales
keep if es_profesional == 1

* Colapsar para sumar el número de programas por región, campos de educación y año
collapse (sum) nprogramas, by(region ocde2013_num año)

* Reemplazar los valores vacíos por cero
replace nprogramas = 0 if missing(nprogramas)

* Ordenar los datos
sort año region ocde2013_num

* Reestructurar los datos
reshape wide nprogramas, i(region año) j(ocde2013_num)
browse
restore


*############################################################################################################
* Programas de MAGISTER en Instituciones de Educación Superior (IES) según campos de educación UNESCO 
*############################################################################################################

preserve
* Filtrar los programas de Postgrado
keep if es_magister == 1

* Colapsar para sumar el número de programas por región, campos de educación y año
collapse (sum) nprogramas, by(region ocde2013_num año)

* Reemplazar los valores vacíos por cero
replace nprogramas = 0 if missing(nprogramas)

* Ordenar los datos
sort año region ocde2013_num

* Reestructurar los datos
reshape wide nprogramas, i(region año) j(ocde2013_num)
browse
restore

*############################################################################################################
* Programas de DOCTORADO en Instituciones de Educación Superior (IES) según campos de educación UNESCO 
*############################################################################################################

preserve
* Filtrar los programas de Postgrado
keep if es_doctorado == 1

* Colapsar para sumar el número de programas por región, campos de educación y año
collapse (sum) nprogramas, by(region ocde2013_num año)

* Reemplazar los valores vacíos por cero
replace nprogramas = 0 if missing(nprogramas)

* Ordenar los datos
sort año region ocde2013_num

* Reestructurar los datos
reshape wide nprogramas, i(region año) j(ocde2013_num)
browse
restore

*############################################################################################################
* Programas de postgrado en Instituciones de Educación Superior (IES) según campos de educación UNESCO 
*############################################################################################################

preserve
* Filtrar los programas de Postgrado
keep if nivelglobal == "Postgrado"

* Colapsar para sumar el número de programas por región, campos de educación y año
collapse (sum) nprogramas, by(region ocde2013_num año)

* Reemplazar los valores vacíos por cero
replace nprogramas = 0 if missing(nprogramas)

* Ordenar los datos
sort año region ocde2013_num

* Reestructurar los datos
reshape wide nprogramas, i(region año) j(ocde2013_num)
browse
restore