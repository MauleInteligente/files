*################################################################################################
* APR-9.6.1. Personas que conocen instituciones o programas asociadas a la CTI
*################################################################################################
*Fórmula: APR-6.1 = (Personas que conocen instituciones o programas asociados a la CTI/ totla encuestados) x 100 según grupo de edad

*#Borramos memoria, carga de resultados sin interrupciones y decimal point (,)
clear
set more off
set dp comma, permanently
* Paso 1:  Llamando base de datos BD24
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD24_Encuesta Nacional de Percepción Social de la CTCI\BD procesada\BD EPSCT 2015-2018-2022 homologada.dta", clear

* Paso 2: Generando variables a utilizar para el indicador
***
*Creando variables x tipo de visita con opción 1 "Sí"
g 		MinisterioCTI=(T_Q_54_1==1) //Ministerio de CTI
g 		ProgramasCTI=(T_Q_54_2==1|T_Q_54_3==1) //Programa Explora o programa Ciencia Pública
g 	    InstitucionalCTI=(MinisterioCTI==1|ProgramasCTI==1) //

***
*Ajustando variables por tipo de visita con factor de expansión
foreach var in MinisterioCTI ProgramasCTI InstitucionalCTI {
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

* Paso 3: Aplicando collapse de variables por tipo de visita por año, región y rango de edad
collapse (sum) MinisterioCTI ProgramasCTI InstitucionalCTI Encuestados, by (t Region RangoEdad)
format %10.0fc MinisterioCTI ProgramasCTI InstitucionalCTI Encuestados

* Paso 4: Generando indicador
foreach var in MinisterioCTI ProgramasCTI InstitucionalCTI {
	g Personas_`var'=`var'/Encuestados //Participación de personas x tipo de visita y rango de edad/Total personas encuestadas
	format %5.3fc Personas_`var'
} 

sort t Region

export excel using "4.3 Indicadores\9.Apropiación CTCI\9.6 Conocimiento institucional\APR-9.6.1 Conocimiento Institucional CTI\1.APR-9.6.1_calculo.xlsx", sheet("APR-6.1", modify) firstrow(variables) keepcellfmt


