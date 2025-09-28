*Cargar base de datos de Becas adjudicadas por la Agencia Nacional de Investigación y Desarrollo (ANID) desde 2015

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD17_Registro de becas adjudicadas por AnID\bd17_07_11_2024.dta"
 
*############################################################################################
* BECAS de magíster según país de destino
*############################################################################################

preserve
* Filtrar solo los que pertenezcan a magíster
keep if NIVEL_BECA == "MAGISTER"

* Colapsar los datos para contar alumnos por región de origen , año y país del programa
collapse (count) becados = N, by(AGNO_FALLO PAIS_PROGRAMA)
gsort AGNO_FALLO PAIS_PROGRAMA

* Cambiar el formato para mostrar los datos
reshape wide becados, i(PAIS_PROGRAMA) j(AGNO_FALLO)

* Navegar los datos en vista de tabla
browse
restore 

*############################################################################################
* Becas de DOCTORADO según país de destino
*############################################################################################

preserve
* Filtrar solo los que pertenezcan a doctorado
keep if NIVEL_BECA == "DOCTORADO"

* Colapsar los datos para contar becados por región de origen , año y país del programa
collapse (count) becados = N, by(AGNO_FALLO PAIS_PROGRAMA)
gsort AGNO_FALLO PAIS_PROGRAMA

* Cambiar el formato para mostrar género como supercolumnas y años como columnas
reshape wide becados, i(PAIS_PROGRAMA) j(AGNO_FALLO)

* Navegar los datos en vista de tabla
browse
restore 

*############################################################################################
* Becas de magíster según país de destino y región de origen
*############################################################################################

preserve
* Filtrar solo los alumnos que pertenezcan a magíster
keep if NIVEL_BECA == "MAGISTER"

* Colapsar los datos para contar alumnos por región de origen , año y país del programa
collapse (count) becados = N, by(REGION_num AGNO_FALLO PAIS_PROGRAMA)
gsort AGNO_FALLO REGION_num PAIS_PROGRAMA

* Cambiar el formato para mostrar los datos
reshape wide becados, i(REGION_num PAIS_PROGRAMA) j(AGNO_FALLO)

* Navegar los datos en vista de tabla
browse
restore


*############################################################################################
* Becas de magíster según destino y región de origen
*############################################################################################

preserve
* Filtrar solo los alumnos que pertenezcan a magíster
keep if NIVEL_BECA == "MAGISTER"

* Colapsar los datos para contar alumnos por región de origen , año y país del programa
collapse (count) becados = N, by(REGION_num AGNO_FALLO DESTINO)
gsort AGNO_FALLO REGION_num DESTINO

* Cambiar el formato para mostrar los datos
reshape wide becados, i(REGION_num DESTINO) j(AGNO_FALLO)

* Navegar los datos en vista de tabla
browse
restore

*############################################################################################
* Becas de DOCTORADO según país de destino y región de origen
*############################################################################################

preserve
* Filtrar solo los que pertenezcan a DOCTORADO
keep if NIVEL_BECA == "DOCTORADO"

* Colapsar los datos para contar becados por región de origen , año y país del programa
collapse (count) becados = N, by(REGION_num AGNO_FALLO PAIS_PROGRAMA)
gsort AGNO_FALLO REGION_num PAIS_PROGRAMA

* Cambiar el formato para mostrar género como supercolumnas y años como columnas
reshape wide becados, i(REGION_num PAIS_PROGRAMA) j(AGNO_FALLO)

* Navegar los datos en vista de tabla
browse
restore

*############################################################################################
* Becas de magíster según destino y región de origen
*############################################################################################

preserve
* Filtrar solo los alumnos que pertenezcan a magíster
keep if NIVEL_BECA == "DOCTORADO"

* Colapsar los datos para contar alumnos por región de origen , año y país del programa
collapse (count) becados = N, by(REGION_num AGNO_FALLO DESTINO)
gsort AGNO_FALLO REGION_num DESTINO

* Cambiar el formato para mostrar los datos
reshape wide becados, i(REGION_num DESTINO) j(AGNO_FALLO)

* Navegar los datos en vista de tabla
browse
restore

*############################################################################################
* Becas de magíster segun región de origen
*############################################################################################

preserve
* Filtrar solo los alumnos que pertenezcan a magíster
keep if NIVEL_BECA == "MAGISTER"

* Colapsar los datos para contar alumnos por región de origen , año y país del programa
collapse (count) becados = N, by(REGION_num AGNO_FALLO)
gsort AGNO_FALLO REGION_num

* Cambiar el formato para mostrar los datos
reshape wide becados, i(REGION_num) j(AGNO_FALLO)

* Navegar los datos en vista de tabla
browse
restore

*############################################################################################
* Becas de DOCTORADO según región de origen
*############################################################################################

preserve
* Filtrar solo los que pertenezcan a DOCTORADO
keep if NIVEL_BECA == "DOCTORADO"

* Colapsar los datos para contar becados por región de origen , año y país del programa
collapse (count) becados = N, by(REGION_num AGNO_FALLO)
gsort AGNO_FALLO REGION_num

* Cambiar el formato para mostrar género como supercolumnas y años como columnas
reshape wide becados, i(REGION_num) j(AGNO_FALLO)

* Navegar los datos en vista de tabla
browse
restore



***********************************************************************************************
* Número total de personas adultas (25-64 años) por región (CASEN 2022)
***********************************************************************************************

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD Original\Base de datos Casen 2022 STATA_18 marzo 2024.dta"
label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota" 16 "Ñuble"
label values region region_lbl

preserve
* Filtrar la población entre (25-64 años)
keep if (edad>24 & edad<65)

*contar las personas por región dentro de ese rango de edad
collapse (count) id_persona [pweight = expr], by(region)
browse
restore

***********************************************************************************************
* Número total de personas adultas (25-64 años) por región (CASEN 2017)
***********************************************************************************************
use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD Original\Casen 2017.dta"

label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota" 16 "Ñuble"
label values region region_lbl

preserve
* Filtrar la población entre (25-64 años)
keep if (edad>24 & edad<65)

*contar las personas por región dentro de ese rango de edad
collapse (count) id_vivienda [pweight = expr], by(region)
browse
restore

***********************************************************************************************
* Número total de personas adultas (25-64 años) por región (CASEN 2015)
***********************************************************************************************
use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD Original\Casen 2015.dta"

label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota"
label values region region_lbl

preserve
* Filtrar la población entre (25-64 años)
keep if (edad>24 & edad<65)

*contar las personas por región dentro de ese rango de edad
collapse (count) id_vivienda [pweight = expr], by(region)
browse
restore

***********************************************************************************************
* Número total de personas adultas (25-64 años) por región (CASEN 2013)
***********************************************************************************************
use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD Original\casen_2013_mn_b_principal.dta"

label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota"
label values region region_lbl

preserve
* Filtrar la población entre (25-64 años)
keep if (edad>24 & edad<65)

*contar las personas por región dentro de ese rango de edad
collapse (count) folio [pweight = expr], by(region)
browse
restore