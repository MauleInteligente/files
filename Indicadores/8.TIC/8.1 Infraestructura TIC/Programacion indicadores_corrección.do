
*#############################################
* Undécima encuesta 2025
*#############################################

clear

use "C:\Users\Usuario\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD31_Encuesta de Acceso, usos y usuarios de Internet\0. Undécima encuesta 2025\BBDD_Subtel2024_03022025.dta", clear
rename *, lower
gen reg=	1	if cod_region==	1
replace reg=	2	if cod_region==	2
replace reg=	3	if cod_region==	3
replace reg=	4	if cod_region==	4
replace reg=	5	if cod_region==	5
replace reg=	6	if cod_region==	6
replace reg=	7	if cod_region==	7
replace reg=	8	if cod_region==	8
replace reg=	9	if cod_region==	9
replace reg=	10	if cod_region==	10
replace reg=	11	if cod_region==	11
replace reg=	12	if cod_region==	12
replace reg=	13	if cod_region==	13
replace reg=	14	if cod_region==	14
replace reg=	15	if cod_region==	15
replace reg=	16	if cod_region==	16


*TIC-8.1.1_Penetración internet 
/* VARIABLES DE LA BASE DE DATOS A UTILIZAR*/

* p1 =  ¿Los miembros de este hogar tienen acceso propio y pagado a Internet desde el hogar, sin importar si lo utilizan o no? (1 si)

gen p1_d=(p1==1)
gen contar=1
/*Hogares con internet*/table reg zona [pweight = pond_hogar_fe], contents(sum p1_d ) row col format(%9.0f)
/*Total Hogares */table reg zona [pweight = pond_hogar_fe], contents(sum contar ) row col format(%9.0f)

* 8.1.2 Dispositivo o equipos usados para acceder a internet
/* VARIABLES DE LA BASE DE DATOS A UTILIZAR
Pregunta P.3.- ¿Cuál o cuáles de estos dispositivos o equipos utilizan los miembros de este hogar para acceder a Internet en EL HOGAR?

p3_1 Computador fijo (PC, DESKTOP) ¿Cuál o cuáles de estos dispositivos o
p3_2 Computador portátil (notebook / laptop o netbook) ¿Cuál o cuáles de
p3_3 Tablet (Ipad, Galaxy TAB, Xperia Tablet, HP palm touchpad, etc.) ¿Cuál
p3_4 Teléfono móvil o Smartphone (Iphone, Samsung, Xiaomi, Galaxy, LG, etc.)

*/

foreach var in p3_4 p3_2 p3_1 p3_3 {
    gen `var'_d = (`var' == 1)
}

*
/*Total -maule*/ mean p3_4_d p3_2_d p3_1_d p3_3_d [pweight=pond_hogar_fe] if cod_region==7 
/*Total-Nal*/ mean p3_4_d p3_2_d p3_1_d p3_3_d [pweight=pond_hogar_fe] 
/*Urbana-maule*/ mean p3_4_d p3_2_d p3_1_d p3_3_d [pweight=pond_hogar_fe] if cod_region==7 & zona==1
/*Urbana-Nal*/ mean p3_4_d p3_2_d p3_1_d p3_3_d [pweight=pond_hogar_fe] if zona==1
/*Rural-maule*/ mean p3_4_d p3_2_d p3_1_d p3_3_d [pweight=pond_hogar_fe] if cod_region==7  & zona==2
/*Rural-Nal*/  mean p3_4_d p3_2_d p3_1_d p3_3_d [pweight=pond_hogar_fe] if  zona==2

* Formas de Acceso a Internet
*(Fija, Movil, Fija+Movil, no sabe)
*VARIABLES
*	p4_1	BANDA ANCHA FIJA [ADSL / CABLE MODEM / FIBRA ÓPTICA / OTRA] YA SEA POR CABLE O
*	p4_2	BANDA ANCHA MÓVIL [BAM] [P4.- ¿Dispone usted de alguna o algunas de las siguie
*	p4_3	INTERNET MÓVIL CON PLAN O BOLSA DE GIGAS/MEGAS DE UN TELÉFONO MÓVIL [SMARTPHO
*	p4_4	CONEXIÓN SATELITAL [P4.- ¿Dispone usted de alguna o algunas de las siguientes

gen fija=(p4_1==1)
gen movil=(p4_2==1 | p4_3==1)
gen fijaymovil=(p4_1==1 & p4_2==1)
gen satelital=(p4_4==1)

sum fija movil fijaymovil

/*Total -maule*/ mean fija movil fijaymovil satelital [pweight=pond_hogar_fe] if cod_region==7 
/*Rural-maule*/ mean fija movil fijaymovil satelital[pweight=pond_hogar_fe] if cod_region==7  & zona==2
/*Urbana-maule*/ mean fija movil fijaymovil satelital [pweight=pond_hogar_fe] if cod_region==7 & zona==1



*****Conexiones de internet móvil 4G o 5G
*Porcentaje de las conexiones de banda ancha móvil o internet móvil  

gen movil2=(movil==1 | p4_3==1)

*p12_11, 4G [P12.- ¿Alguna o algunas de las conexiones de Banda ancha móvil o interne
*p12_21 5G [P12.- ¿Alguna o algunas de las conexiones de Banda ancha móvil o interne
*p12_3 ninguna de las dos [P12.- ¿Alguna o algunas de las conexiones de Banda ancha
*p12_99  No sabe [P12.- ¿Alguna o algunas de las conexiones de Banda ancha móvil o intern
 

foreach var in p12_11 p12_21 p12_3 p12_99 {
    gen `var'_d = (`var' == 1)
}

*
/*Rural-maule*/ mean p12_11_d p12_21_d  [pweight=pond_hogar_fe] if cod_region==7  & zona==2 & movil2==1
/*Urbana-maule*/ mean p12_11_d p12_21_d  [pweight=pond_hogar_fe] if cod_region==7 & zona==1 & movil2==1
/*Total -maule*/ mean p12_11_d p12_21_d [pweight=pond_hogar_fe] if cod_region==7 & movil2==1 

*USOS
gen obtener_info = 0 
replace obtener_info = 1 if q21_1==1 | q21_2==1 | q21_3==1 | q21_5==1 | q21_5==1 | q21_6==1 | q21_7==1 | q21_8==1

gen comunicaciones = 0
replace comunicaciones = 1 if q21_9==1 | q21_10==1 | q21_11==1 | q21_12==1 | q21_13==1 | q21_14==1 | q21_15==1 | q21_16==1

gen recreativas = 0
replace recreativas = 1 if q21_17==1 | q21_18==1 | q21_19==1 | q21_20==1 | q21_21==1 | q21_22==1

gen estado = 0
replace estado = 1 if q21_23==1 | q21_24==1 | q21_25==1 | q21_26==1 | q21_27==1 | q21_28==1

gen comercio = 0
replace comercio = 1 if q21_29==1 | q21_30==1 | q21_31==1 | q21_32==1 

gen laboral = 0
replace laboral = 1 if q21_33==1 | q21_34==1 | q21_35==1 | q21_36==1 | q21_37==1 

gen otros = 0
replace otros = 1 if q21_38==1 | q21_39==1 | q21_40==1 | q21_41==1 

table cod_region zona [pweight =pond_hogar_fe], contents(sum obtener_info sum comunicaciones sum recreativas sum estado sum comercio ) row col format(%9.0g)
table cod_region zona [pweight =pond_hogar_fe], contents(sum laboral sum otros  ) row col format(%9.0g)


/*Total -maule*/ mean obtener_info comunicaciones recreativas estado comercio laboral otros [pweight=pond_hogar_fe] if cod_region==7 

* Personas que usan (E-GOVERNMENT)
gen government = 0
replace government = 1 if q21_23==1 | q21_24==1 | q21_25==1 | q21_26==1 | q21_27==1 | q21_28==1

/*Total -maule*/ mean government [pweight=pond_hogar_fe] if cod_region==7 
/*Total -nacional*/ mean government [pweight=pond_hogar_fe]


*Usos trato con el estado
gen descargar_formularios = 0 
replace descargar_formularios = 1 if q21_23==1

gen completar_formularios = 0 
replace completar_formularios = 1 if q21_24==1

gen consultas = 0 
replace consultas = 1 if q21_25==1

gen pagos = 0 
replace pagos = 1 if q21_26==1

gen tramites = 0 
replace tramites = 1 if q21_27==1

gen votar = 0 
replace votar = 1 if q21_28==1

/*Total -maule*/ mean descargar_formularios completar_formularios consultas pagos tramites votar [pweight=pond_hogar_fe] if cod_region==7 

*#############################################
* Décima Encuesta 2024
*#############################################
clear
use "C:\Users\Usuario\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD31_Encuesta de Acceso, usos y usuarios de Internet\1. Décima Encuesta 2024\BD Original\BBDD_Acceso_y_uso_Internet_v4.dta", clear
rename *, lower

* 8.1.2 Dispositivo o equipos usados para acceder a internet

/* VARIABLES DE LA BASE DE DATOS A UTILIZAR
*P3
P3_1 Computador fijo (PC, DESKTOP) 
P3_2 Computador portátil (notebook / laptop o netbook) 
P3_3 Tablet (Ipad, Galaxy TAB, Xperia Tablet, HP palm touchpad,etc.)
P3_4 Teléfono móvil o Smartphone (Iphone, Samsung, Xiaomi,Galaxy, LG, etc.)
P3_5 Consola de juegos (WII, Nintendo, PS-3, PS-4, PS-5, XBOX,etc.)
P3_6 TV con conexión a internet habilitada (Smart TV) 
P3_7 Reproductores de streaming de TV (Roku, Chromecast, Amazon Fire, Xiaomi mi TV, Apple tv, etc.)
P3_8 Otros: 

Pregunta P.3.- ¿Cuál o cuáles de estos dispositivos o equipos utilizan los miembros de este hogar para acceder a Internet en EL HOGAR?

p3_1 Computador fijo (PC, DESKTOP) ¿Cuál o cuáles de estos dispositivos o
p3_2 Computador portátil (notebook / laptop o netbook) ¿Cuál o cuáles de
p3_3 Tablet (Ipad, Galaxy TAB, Xperia Tablet, HP palm touchpad, etc.) ¿Cuál
p3_4 Teléfono móvil o Smartphone (Iphone, Samsung, Xiaomi, Galaxy, LG, etc.)

*/

foreach var in p3_1 p3_2 p3_3 p3_4 p3_5 p3_6 p3_7 p3_8 {
    gen `var'_d = (`var' == 1)
}

*
/*Teléfono móvil o smartphone	
Computador portatil	
Computador fijo	
Tablet u otro dispositivo*/

/*Total -maule*/ mean p3_4_d p3_2_d p3_1_d p3_3_d [pweight=fe_hogar] if cod_region==7 
/*Total-Nal*/ mean p3_4_d p3_2_d p3_1_d p3_3_d [pweight=fe_hogar] 
/*Urbana-maule*/ mean p3_4_d p3_2_d p3_1_d p3_3_d [pweight=fe_hogar] if cod_region==7 & zona==1
/*Urbana-Nal*/ mean p3_4_d p3_2_d p3_1_d p3_3_d [pweight=fe_hogar] if zona==1
/*Rural-maule*/ mean p3_4_d p3_2_d p3_1_d p3_3_d [pweight=fe_hogar] if cod_region==7  & zona==2
/*Rural-Nal*/  mean p3_4_d p3_2_d p3_1_d p3_3_d [pweight=fe_hogar] if  zona==2


* Formas de Acceso a Internet
*(Fija, Movil, Fija+Movil, no sabe)
*VARIABLES
*	p4_1	BANDA ANCHA FIJA [ADSL CABLE MODEM / FIBRA ÓPTICA / OTRA] YA SEA POR CABLE O
*	p4_2	BANDA ANCHA MÓVIL [BAM] [P4.- ¿Dispone usted de alguna o algunas de las siguie
*	p4_3	INTERNET MÓVIL CON PLAN O BOLSA DE GIGAS/MEGAS DE UN TELÉFONO MÓVIL [SMARTPHO
*	p4_4	CONEXIÓN SATELITAL [P4.- ¿Dispone usted de alguna o algunas de las siguientes

gen fija=(p4_1==1)
gen movil=(p4_2==1 | p4_3==1)
gen fijaymovil=(p4_1==1 & p4_2==1)
gen satelital=(p4_4==1)

sum fija movil fijaymovil

/*Total -maule*/ mean fija movil fijaymovil satelital [pweight=fe_hogar] if cod_region==7 
/*Rural-maule*/ mean fija movil fijaymovil satelital [pweight=fe_hogar] if cod_region==7  & zona==2
/*Urbana-maule*/ mean fija movil fijaymovil satelital [pweight=fe_hogar] if cod_region==7 & zona==1

*************Conexiones de internet móvil 4G o 5G
*p12_SÍ, 4G [P12.- ¿Alguna o algunas de las conexiones de Banda ancha móvil o interne
*p12_21 Sí, 5G [P12.- ¿Alguna o algunas de las conexiones de Banda ancha móvil o interne
*p12_3 NO, ninguna de las dos [P12.- ¿Alguna o algunas de las conexiones de Banda ancha
*p12_99  No sabe [P12.- ¿Alguna o algunas de las conexiones de Banda ancha móvil o intern

gen movil2=(movil==1 | p4_3==1)
foreach var in p12_1 p12_21 p12_3 p12_99 {
    gen `var'_d = (`var' == 1)
}

*
/*Rural-maule*/ mean p12_1_d p12_21_d [pweight=fe_hogar] if cod_region==7  & zona==2 & movil2==1 
/*Urbana-maule*/ mean p12_1_d p12_21_d  [pweight=fe_hogar] if cod_region==7 & zona==1 & movil2==1 
/*Total -maule*/ mean p12_1_d p12_21_d  [pweight=fe_hogar] if cod_region==7 & movil2==1 

* Personas que usan (E-GOVERNMENT)
gen government = 0
replace government = 1 if q21_23==1 | q21_24==1 | q21_25==1 | q21_26==1 | q21_27==1 | q21_28==1

/*Total -maule*/ mean government [pweight=fe_hogar] if cod_region==7 
/*Total -nacional*/ mean government [pweight=fe_hogar]


*#############################################
* Nóvena Encuesta 2017
*#############################################
clear
use "C:\Users\Usuario\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD31_Encuesta de Acceso, usos y usuarios de Internet\2. Nóvena Encuesta 2017\BD original\BBDD_IX_Encuesta_VFINAL_PUB.dta", clear
* Reenombrar los nombres de las regiones en la base de datos

* 8.1.2 Dispositivo o equipos usados para acceder a internet


/* VARIABLES DE LA BASE DE DATOS A UTILIZAR
*P3
P6_2_1 Computador fijo (PC, DESKTOP) 
P6_2_2 Computador portátil (notebook / laptop o netbook) 
P6_2_3 Tablet (Ipad, Galaxy TAB, Xperia Tablet, HP palm touchpad,etc.)
P6_2_4 Teléfono móvil o Smartphone (Iphone, Samsung, Xiaomi,Galaxy, LG, etc.)
P6_2_5 Consola de juegos (WII, Nintendo, PS-3, PS-4, PS-5, XBOX,etc.)
P6_2_6 TV con conexión a internet habilitada (Smart TV) 
P6_2_7 tros 

*/
gen P6_2_1_d=(P6_2_1==1)
gen P6_2_2_d=(P6_2_2==2)
gen P6_2_3_d=(P6_2_3==3)
gen P6_2_4_d=(P6_2_4==4)
gen P6_2_5_d=(P6_2_5==5)
gen P6_2_6_d=(P6_2_6==6)
gen P6_2_7_d=(P6_2_7==7)

*
/*Teléfono móvil o smartphone	
Computador portatil	
Computador fijo	
Tablet u otro dispositivo*/

/*Total -maule*/ mean P6_2_4_d P6_2_2_d  P6_2_1_d P6_2_3_d [pweight=FACTOR_HOGAR] if REGION==7 
/*Total-Nal*/ mean P6_2_4_d P6_2_2_d  P6_2_1_d P6_2_3_d [pweight=FACTOR_HOGAR] 
/*Urbana-maule*/ mean P6_2_4_d P6_2_2_d  P6_2_1_d P6_2_3_d [pweight=FACTOR_HOGAR] if REGION==7 & ZONA==1
/*Urbana-Nal*/ mean P6_2_4_d P6_2_2_d  P6_2_1_d P6_2_3_d [pweight=FACTOR_HOGAR] if ZONA==1
/*Rural-maule*/ mean P6_2_4_d P6_2_2_d  P6_2_1_d P6_2_3_d[pweight=FACTOR_HOGAR] if REGION==7  & ZONA==2
/*Rural-Nal*/  mean P6_2_4_d P6_2_2_d  P6_2_1_d P6_2_3_d[pweight=FACTOR_HOGAR] if  ZONA==2


* Formas de Acceso a Internet
*(Fija, Movil, Fija+Movil, no sabe)
*VARIABLES
*	P7_C_1	- ¿Cuál es la modalidad de pago de BANDA ANCHA FIJA O WIFI?			
*	P7_C_2	- ¿Cuál es la modalidad de pago de BANDA ANCHA MÓVIL?			
*	P7_C_3	.- ¿Cuál es la modalidad de pago de INTERNET MÓVIL con PLAN	O	BOLSA	DE
*	P7_C_4	- ¿Cuál es la modalidad de pago de INTERNET MÓVIL con PLAN	O	BOLSA	DE
*	P7_C_5	- ¿Cuál es la modalidad de pago de CONEXIÓN SATELITAL?			

gen fija=(P7_C_1==1)
gen movil=(P7_C_2==1 | P7_C_3==1 | P7_C_4==1)
gen fijaymovil=0
gen satelital=(P7_C_5==1)

sum fija movil fijaymovil satelital 

/*Rural-maule*/ mean fija movil fijaymovil satelital  [pweight=FACTOR_HOGAR] if REGION==7  & ZONA==2
/*Urbana-maule*/ mean fija movil fijaymovil satelital [pweight=FACTOR_HOGAR] if REGION==7 & ZONA==1
/*Total -maule*/ mean fija movil fijaymovil satelital [pweight=FACTOR_HOGAR] if REGION==7 

*************Conexiones de internet móvil 4G o 5G
*p12_SÍ, 4G [P12.- ¿Alguna o algunas de las conexiones de Banda ancha móvil o interne
*p12_21 Sí, 5G [P12.- ¿Alguna o algunas de las conexiones de Banda ancha móvil o interne
*p12_3 NO, ninguna de las dos [P12.- ¿Alguna o algunas de las conexiones de Banda ancha
*p12_99  No sabe [P12.- ¿Alguna o algunas de las conexiones de Banda ancha móvil o intern

gen G4= (P_14_1 == 1)


gen movil2=(movil==1)

*
/*Rural-maule*/ mean G4 [pweight=FACTOR_HOGAR] if REGION==7  & ZONA==2 & movil2==1 
/*Urbana-maule*/ mean G4  [pweight=FACTOR_HOGAR] if REGION==7 & ZONA==1 & movil2==1 
/*Total -maule*/ mean G4  [pweight=FACTOR_HOGAR] if REGION==7 & movil2==1 

* Personas que usan (E-GOVERNMENT)
gen government = 0
replace government = 1 if Q14_21==21 | Q14_22==22 | Q14_23==23 | Q14_24==24

/*Total -maule*/ mean government [pweight=FACTOR_HOGAR] if REGION==7 
/*Total -nacional*/ mean government [pweight=FACTOR_HOGAR]



*#############################################
* BASE DE DATOS ENCUESTA 2016
*#############################################
clear
use "C:\Users\Usuario\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD31_Encuesta de Acceso, usos y usuarios de Internet\3. Octava encuesta 2016\BD original\BASE_DATOS_SUBTEL_8A_ENCUESTA_ACCESO_VF.dta", clear

* 8.1.2 Dispositivo o equipos usados para acceder a internet

/* VARIABLES DE LA BASE DE DATOS A UTILIZAR
P601	Computador fijo (PC, DESKTOP)
P602	Computador portátil (notebook / laptop o netbook)
P603	Tablet (Ipad, Galaxy TAB, Xperia Tablet, HP palm touchpad,
P604 Teléfono móvil o Smartphone (Iphone, Galaxy, Palm, Blackberry, Xperia, etc)
P605	Consola de juegos (WII, PS-3, PS-4, ETC.)
P606	TV con conexión a internet habilitada (Smart TV)

*/
foreach var in P601 P602 P603 P604 P605 P606  {
    gen `var'_d = (`var' == 1)
}

*
sum P601_d P602_d P603_d P604_d P605_d P606_d 
*
/*Teléfono móvil o smartphone P604_d	
Computador portatil P602_d 	
Computador fijo	P601_d
Tablet u otro dispositivo P603_d*/ 

/*Total -maule*/ mean P604_d P602_d P601_d P603_d [pweight=FACT_HOGAR] if regionfinal==7 
/*Total-Nal*/ mean P604_d P602_d P601_d P603_d  [pweight=FACT_HOGAR] 
/*Urbana-maule*/ mean P604_d P602_d P601_d P603_d  [pweight=FACT_HOGAR] if regionfinal==7 & zona_cod==1
/*Urbana-Nal*/ mean P604_d P602_d P601_d P603_d  [pweight=FACT_HOGAR] if zona_cod==1
/*Rural-maule*/ mean P604_d P602_d P601_d P603_d  [pweight=FACT_HOGAR] if regionfinal==7  & zona_cod==2
/*Rural-Nal*/  mean P604_d P602_d P601_d P603_d  [pweight=FACT_HOGAR] if  zona_cod==2


* Formas de Acceso a Internet
*(Fija, Movil, Fija+Movil, no sabe)
*VARIABLES

*P7A1 Utiliza un acceso telefónico (ADSL o fibra óptica) o cable para conectar un e
*P7A2 Utiliza banda ancha móvil (USB) para conectar un equipo, por ej.: computador a
*P7A3  Utiliza un teléfono móvil o Smartphone en forma directa y/o para conectar un e


gen fija=(P7A1==1)
gen movil=(P7A2==1 | P7A3==1)
gen fijaymovil=0
gen satelital=0

sum fija movil fijaymovil satelital 

/*Rural-maule*/ mean fija movil fijaymovil satelital  [pweight=FACT_HOGAR] if regionfinal==7  & zona_cod==2
/*Urbana-maule*/ mean fija movil fijaymovil satelital [pweight=FACT_HOGAR] if regionfinal==7 & zona_cod==1
/*Total -maule*/ mean fija movil fijaymovil satelital [pweight=FACT_HOGAR] if regionfinal==7 


**
*************Conexiones de internet móvil 4G o 5G
*p12_SÍ, 4G [P12.- ¿Alguna o algunas de las conexiones de Banda ancha móvil o interne
*p12_21 Sí, 5G [P12.- ¿Alguna o algunas de las conexiones de Banda ancha móvil o interne
*p12_3 NO, ninguna de las dos [P12.- ¿Alguna o algunas de las conexiones de Banda ancha
*p12_99  No sabe [P12.- ¿Alguna o algunas de las conexiones de Banda ancha móvil o intern

gen G4= (P15_1 == 1)
gen movil2=(movil==1)

*
/*Rural-maule*/ mean G4 [pweight=FACT_HOGAR] if regionfinal==7  & zona_cod==2 & movil2==1 
/*Urbana-maule*/ mean G4  [pweight=FACT_HOGAR] if regionfinal==7 & zona_cod==1 & movil2==1 
/*Total -maule*/ mean G4  [pweight=FACT_HOGAR] if regionfinal==7 & zona_cod==1 



/*P.14.1 SÓLO SI P.7.A = 2,3 ó 4
¿Alguna o algunas de las conexiones de Banda ancha móvil o
internet móvil para conectarse desde teléfono o Tablet a Internet,
tiene sistema 4G?*/


