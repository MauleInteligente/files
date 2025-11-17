/*Cargar base de datos de Becas adjudicadas por la Agencia Nacional de Investigación y Desarrollo (ANID) desde 2015

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD17_Registro de becas adjudicadas por AnID\bd17_07_11_2024.dta"

*############################################################################################
* Titulados de becas MAGISTER según región de origen
*############################################################################################
preserve
* Filtrar los becados que se encuentran graduados
keep if ESTADO_GRADUACION == "GRADUADO"
keep if NIVEL_BECA == "MAGISTER"

* Contar los graduados por región
collapse (count) N, by(REGION)
gsort REGION

browse
restore

*############################################################################################
* Titulados de becas DOCTORADO según región de origen
*############################################################################################
preserve
* Filtrar los becados que se encuentran graduados
keep if ESTADO_GRADUACION == "GRADUADO"
keep if NIVEL_BECA == "DOCTORADO"

* Contar los graduados por región
collapse (count) N, by(REGION)
gsort REGION

browse
restore