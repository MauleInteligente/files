*################################################################################################
* APR-9.5.1. Pesonas que consumen información de CTI
*################################################################################################
*Fórmula: APR-5.1 = (Pesonas que consumen información de CTI x tipo de Consumo / total encuestados) x 100 según grupo de edad

*#Borramos memoria, carga de resultados sin interrupciones y decimal point (,)
clear
set more off
set dp comma, permanently
* Paso 1:  Llamando base de datos BD24
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD24_Encuesta Nacional de Percepción Social de la CTCI\BD procesada\BD EPSCT 2015-2018-2022 homologada.dta", clear

* Paso 2: Generando variables a utilizar para el indicador
***
*Creando variables x tipo de Consumo con opción 1 "Sí"
g 		Tv_Internet=(T_Q_42_1==1) //Accede a documentales por televisión o Internet
g 		Diarios_PrensaDigital=(T_Q_42_2==1) //Accede a noticias de CTI que se publican en los diarios o prensa digital
g 		Radio_Podcast=(T_Q_42_3==1) //Accede secciones o programas de radio y/o podcast sobre CTI
g 		Redes_buscadores=(T_Q_42_4==1) //Utiliza Redes sociales o buscadores de internet para acceder a información sobre CTI
g 		Amigos_Flia_Colegas=(T_Q_42_5==1) //Conversa con amigos, familiares o colegas sobre CTI
g 		Consumo_Total=(Tv_Internet==1|Diarios_PrensaDigital==1|Radio_Podcast==1|Redes_buscadores==1|Amigos_Flia_Colegas==1) 


***
*Ajustando variables por tipo de Consumo con factor de expansión
foreach var in Tv_Internet Diarios_PrensaDigital Radio_Podcast Redes_buscadores Amigos_Flia_Colegas Consumo_Total {
	replace `var'=`var'* FEXPpers 
}
***
* Generando total personas encuestadas
g Encuestados=1
tab Encuestados t
*Ajustando variable Encuestados con factor de expansión
replace Encuestados = Encuestados * FEXPpers
***
* Renombrando variable Q_3 como Region
tab Q_3
rename Q_3 Region
tab Region

* Paso 3: Aplicando collapse de variables por tipo de Consumo por año, región y rango de edad
collapse (sum) Tv_Internet Diarios_PrensaDigital Radio_Podcast Redes_buscadores Amigos_Flia_Colegas Consumo_Total Encuestados, by (t Region RangoEdad)
format %10.0fc Tv_Internet Diarios_PrensaDigital Radio_Podcast Redes_buscadores Amigos_Flia_Colegas Consumo_Total Encuestados

* Paso 4: Generando indicador
foreach var in Tv_Internet Diarios_PrensaDigital Radio_Podcast Redes_buscadores Amigos_Flia_Colegas Consumo_Total {
	g Personas_`var'=`var'/Encuestados //Porcentaje de personas x tipo de Consumo y rango de edad/Total personas encuestadas
	format %5.3fc Personas_`var'
} 

sort t Region

export excel using "4.3 Indicadores\9.Apropiación CTCI\9.5 Consumo informativo\APR-9.5.1 Consumo Informativo CTI\1.APR-9.5.1_calculo.xlsx", sheet("APR-5.1", modify) firstrow(variables) keepcellfmt


