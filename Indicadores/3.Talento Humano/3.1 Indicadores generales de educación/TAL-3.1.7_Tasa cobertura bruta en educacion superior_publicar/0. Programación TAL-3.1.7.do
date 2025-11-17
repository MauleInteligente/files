*#############################################
* ABRIR BASE DE DATOS ENCUESTA CASEN 2022
*#############################################
clear
use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD Original\Base de datos Casen 2022 STATA_18 marzo 2024.dta"
set more off
set dp comma
label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota" 16 "Ñuble"
label values region region_lbl

* e6a = ¿Cuál es el nivel educacional al que asiste o el más alto al cual asistió?
* Asiste --> Asiste a establecimiento educacional?

*##############   VALORES E6A    #################################
/* 
1 Nunca asistió
2 Sala cuna
3 Jardín Infantil (Medio menor y Medio mayor)
4 Prekinder/Kinder (Transición menor y Transición Mayor)
5 Educación Especial (Diferencial)
6 Primaria o Preparatoria (Sistema antiguo)
7 Educación Básica
8 Humanidades (Sistema Antiguo)
9 Educación Media Científico-Humanista
10 Técnica, Comercial, Industrial o Normalista (Sistema Antiguo)
11 Educación Media Técnica Profesional
12 Técnico Nivel Superior Incompleto (Carreras 1 a 3 años)
13 Técnico Nivel Superior Completo (Carreras 1 a 3 años)
14 Profesional Incompleto (Carreras 4 o más años)
15 Profesional Completo (Carreras 4 o más años)
16 Postgrado Incompleto
17 Postgrado Completo
99 No sabe/no responde */

***********************************************************************************************
* Tasa cobertura bruta en educacion superior 2022
***********************************************************************************************

preserve
* Configurar el diseño muestral
svyset [pweight=expr]

* Crea una variable binaria (1 si la persona asistiendo a la educación superior, 0 en caso contrario) sin importar la edad
* Se considerará las siguientes categorias de la variable e6a
g en_superior = inlist(e6a, 12, 13, 14, 15, 16, 17) & asiste==1

* Se genera una variable dummy que identifique a las personas en edad teórica de educación superior (18 a 24 años)
g edad_teorica = (edad >= 18 & edad <= 24)

* Se calcula un cociente ponderado entre la población matriculada y la población en edad teórica  de educación superior (18 a 24 años) desagregado por región 
* (Calcula la tasa de cobertura bruta para cada región de Chile.)
svy: ratio en_superior edad_teorica, over(region)
restore 

***********************************************************************************************
**COMPROBACIÓN SIN COMANDO svyset 2022
***********************************************************************************************
preserve
* Se crea una variable binaria (1 si la persona está matriculada en Educación superior y asiste a un centro educacional, 0 en caso contrario)
g en_superior = inlist(e6a, 12, 13, 14, 15, 16, 17) & asiste==1

* Se genera una variable dummy que identifique a las personas en edad teórica de educación superior (18 a 24 años) 
g edad_teorica = (edad >= 18 & edad <= 24)

* Se collapsa las suma de los matriculados en educación superior y las personas en edad teórica de educación superior (18 a 24 años), aplicando los pesos por región
collapse (sum) en_superior edad_teorica [pweight=expr], by(region)

*Se calcula la tasa de cobertura neta por región
g tasa_cobertura_bruta = (en_superior / edad_teorica) * 100
browse
restore


*##################################################
* ABRIR BASE DE DATOS ENCUESTA CASEN 2017
*##################################################
clear
use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD Original\Casen 2017.dta"
set more off
set dp comma
label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota" 16 "Ñuble"
label values region region_lbl

***********************************************************************************************
* Tasa cobertura bruta en educacion superior 2017
***********************************************************************************************
preserve
* Configurar el diseño muestral
svyset [pweight=expr]

* Crea una variable binaria (1 si la persona asistiendo a la educación superior, 0 en caso contrario) sin importar la edad
* Se considerará las siguientes categorias de la variable e6a
g en_superior = inlist(e6a, 12, 13, 14, 15, 16, 17) & asiste==1

* Se genera una variable dummy que identifique a las personas en edad teórica de educación superior (18 a 24 años)
g edad_teorica = (edad >= 18 & edad <= 24)

* Se calcula un cociente ponderado entre la población matriculada y la población en edad teórica  de educación superior (18 a 24 años) desagregado por región 
* (Calcula la tasa de cobertura bruta para cada región de Chile.)
svy: ratio en_superior edad_teorica, over(region)
restore 

*##################################################
* BASE DE DATOS ENCUESTA CASEN 2015
*##################################################

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD Original\Casen 2015.dta"
set more off
set dp comma
label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota" 16 "Ñuble"
label values region region_lbl

***********************************************************************************************
* Tasa cobertura bruta en educacion superior 2015
***********************************************************************************************
preserve
* Configurar el diseño muestral
svyset [pweight=expr]

* Crea una variable binaria (1 si la persona asistiendo a la educación superior, 0 en caso contrario) sin importar la edad
* Se considerará las siguientes categorias de la variable e6a
g en_superior = inlist(e6a, 12, 13, 14, 15, 16, 17) & asiste==1

* Se genera una variable dummy que identifique a las personas en edad teórica de educación superior (18 a 24 años)
g edad_teorica = (edad >= 18 & edad <= 24)

* Se calcula un cociente ponderado entre la población matriculada y la población en edad teórica  de educación superior (18 a 24 años) desagregado por región 
* (Calcula la tasa de cobertura bruta para cada región de Chile.)
svy: ratio en_superior edad_teorica, over(region)
restore 

*##################################################
* BASE DE DATOS ENCUESTA CASEN 2013
*##################################################

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD Original\casen_2013_mn_b_principal.dta"
set more off
set dp comma
label define region_lbl 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins" 7 "Maule" 8 "Biobío"	9 "La Araucanía" 10 "Los Lagos"	11 "Aysén" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota" 16 "Ñuble"
label values region region_lbl

***********************************************************************************************
* Tasa cobertura bruta en educacion superior 2013
***********************************************************************************************
preserve
* Configurar el diseño muestral
svyset [pweight=expr]

* Crea una variable binaria (1 si la persona asistiendo a la educación superior, 0 en caso contrario) sin importar la edad
* Se considerará las siguientes categorias de la variable e6a
g en_superior = inlist(e6a, 12, 13, 14, 15, 16, 17) & asiste==1

* Se genera una variable dummy que identifique a las personas en edad teórica de educación superior (18 a 24 años)
g edad_teorica = (edad >= 18 & edad <= 24)

* Se calcula un cociente ponderado entre la población matriculada y la población en edad teórica  de educación superior (18 a 24 años) desagregado por región 
* (Calcula la tasa de cobertura bruta para cada región de Chile.)
svy: ratio en_superior edad_teorica, over(region)
restore 
	
	
	
	
	
	


	
	


