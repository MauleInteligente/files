*LEER LA BASE DE DATOS DE BASE DE DATOS DE MATRICULA DE EDUCACION SUPERIOR

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD37_Servicio de Información de Educación Superior (SIES)\BD37-1_Matriculados en Educación Superior\bd37-1.dta"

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
keep if carreraclasificaciónnivel2 == "Carreras Técnicas"

* Colapsar para sumar el número de programas por región, campos de educación y año
collapse (count) nombrecarrera_num, by(región cinef2013área_num añoNumero)

* Reemplazar los valores vacíos por cero
replace nombrecarrera_num = 0 if missing(nombrecarrera_num)

* Ordenar los datos
sort añoNumero región cinef2013área_num

* Reestructurar los datos
reshape wide nombrecarrera_num, i(región añoNumero) j(cinef2013área_num)
browse
restore

*################################################################################################
* Programas PROFESIONALES en Instituciones de Educación Superior (IES) según campos de educación UNESCO 
*################################################################################################

preserve
* Filtrar los programas
keep if carreraclasificaciónnivel2 == "Carreras Profesionales"

* Colapsar para sumar el número de programas por región, campos de educación y año
collapse (count) nombrecarrera_num, by(región cinef2013área_num añoNumero)

* Reemplazar los valores vacíos por cero
replace nombrecarrera_num = 0 if missing(nombrecarrera_num)

* Ordenar los datos
sort añoNumero región cinef2013área_num

* Reestructurar los datos
reshape wide nombrecarrera_num, i(región añoNumero) j(cinef2013área_num)
browse
restore

*############################################################################################################
* Programas de MAGISTER en Instituciones de Educación Superior (IES) según campos de educación UNESCO 
*############################################################################################################

preserve
* Filtrar los programas
keep if carreraclasificaciónnivel2 == "Magister"

* Colapsar para sumar el número de programas por región, campos de educación y año
collapse (count) nombrecarrera_num, by(región cinef2013área_num añoNumero)

* Reemplazar los valores vacíos por cero
replace nombrecarrera_num = 0 if missing(nombrecarrera_num)

* Ordenar los datos
sort añoNumero región cinef2013área_num

* Reestructurar los datos
reshape wide nombrecarrera_num, i(región añoNumero) j(cinef2013área_num)
browse
restore

*############################################################################################################
* Programas de DOCTORADO en Instituciones de Educación Superior (IES) según campos de educación UNESCO 
*############################################################################################################

preserve
* Filtrar los programas
keep if carreraclasificaciónnivel2 == "Doctorado"

* Colapsar para sumar el número de programas por región, campos de educación y año
collapse (count) nombrecarrera_num, by(región cinef2013área_num añoNumero)

* Reemplazar los valores vacíos por cero
replace nombrecarrera_num = 0 if missing(nombrecarrera_num)

* Ordenar los datos
sort añoNumero región cinef2013área_num

* Reestructurar los datos
reshape wide nombrecarrera_num, i(región añoNumero) j(cinef2013área_num)
browse
restore
