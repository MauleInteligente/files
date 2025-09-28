*#########################################################
* LEER LA BASE DE DATOS EME 7 AÑO 2022
*#########################################################

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD18_Encuesta de Microemprendimiento (EME)\EME7 - 2022\Base de datos full VII EME Stata.dta"

*#########################################################
* Formación académica de emprendedores
*#########################################################

/*CINE_EME_RED --> Educación Recodificada
1. Sin Educación formal o Nivel ignorado
2. Básica
3. Media
4. Superior Técnica
5. Superior Universitaria
6. Postítulo, Magister o Doctorados
*/

preserve
collapse (count) Enc_rph [pweight = FACTOR_EME], by(REGION CINE_EME_RED)
sort REGION

* Cambiar la estructura de la visualización de los datos
reshape wide Enc_rph, i(REGION) j(CINE_EME_RED)
browse
restore

*#########################################################
* LEER LA BASE DE DATOS EME 6 AÑO 2019
*#########################################################

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD18_Encuesta de Microemprendimiento (EME)\EME6 - 2019\Base de datos full VI EME Stata.dta"

* factor_EME --> factor de expansión VI EME
* factor_cal --> factor de expansión recalibrado base 2017

/*cine_EME --> Educación Recodificada
1 Sin educación formal o nivel ignorado
2 Básica
3 Media
4 Superior técnica
5 Superior universitaria
6 Postítulo o magíster */

preserve
collapse (count) Enc_rph [pweight = Factor_EME], by(region cine_EME)
sort region

* Cambiar la estructura de la visualización de los datos
reshape wide Enc_rph, i(region) j(cine_EME)
browse
restore


*#########################################################
* LEER LA BASE DE DATOS EME 5 AÑO 2017
*#########################################################
use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD18_Encuesta de Microemprendimiento (EME)\EME5 - 2017\Base de datos Full V EME Stata.dta"

/*cine_EME --> Educación Recodificada
1 Sin educación formal o nivel ignorado
2 Básica
3 Media
4 Superior técnica
5 Superior universitaria
6 Postítulo o magíster */

preserve
collapse (count) Enc_ID [pweight = Factor_EME], by(region cine_EME)
sort region

* Cambiar la estructura de la visualización de los datos
reshape wide Enc_ID, i(region) j(cine_EME)
browse
restore

