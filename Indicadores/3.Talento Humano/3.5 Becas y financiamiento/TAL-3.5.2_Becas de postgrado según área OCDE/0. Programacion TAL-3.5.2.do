*Cargar base de datos de Becas adjudicadas por la Agencia Nacional de Investigación y Desarrollo (ANID) desde 2015

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD17_Registro de becas adjudicadas por AnID\bd17_07_11_2024.dta"
 
*############################################################################################
* Becas de magíster según área del conocimiento
*############################################################################################
preserve
* Filtrar los becados que pertenezcan a magíster
keep if NIVEL_BECA == "MAGISTER"

* Colapsar los datos para contar alumnos por región, año y género
collapse (count) N, by(REGION_num AGNO_FALLO ocde)
sort REGION_num AGNO_FALLO ocde

* Cambiar el formato para mostrar los datos
reshape wide N, i(AGNO_FALLO REGION_num) j(ocde)

* Navegar los datos en vista de tabla
browse
restore

*############################################################################################
* Becas de DOCTORADO según área del conocimiento
*############################################################################################

preserve
* Filtrar los becados que pertenezcan a DOCTORADO
keep if NIVEL_BECA == "DOCTORADO"

* Colapsar los datos para contar alumnos por región, año y género
collapse (count) N, by(REGION_num AGNO_FALLO ocde)
sort REGION_num AGNO_FALLO ocde

* Cambiar el formato para mostrar los datos
reshape wide N, i(AGNO_FALLO REGION_num) j(ocde)

* Navegar los datos en vista de tabla
browse
restore

/* Saber valores de la variable ocde:
label list `: value label ocde'
*/
