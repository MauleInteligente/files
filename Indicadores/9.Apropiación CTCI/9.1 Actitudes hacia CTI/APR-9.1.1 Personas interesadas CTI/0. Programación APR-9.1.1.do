*################################################################################################
* APR-9.1.1 Personas con interés en CTI
*################################################################################################
*Fórmula: APR-1 = (Personas con interés en CTI x tema de interés/Total personas encuestadas)x100 según grupo de edad
*#Borramos memoria, carga de resultados sin interrupciones y decimal point (,)
clear
set more off
set dp comma, permanently
* Paso 1:  Llamando base de datos BD24
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD24_Encuesta Nacional de Percepción Social de la CTCI\BD procesada\BD EPSCT 2015-2018-2022 homologada.dta", clear
* Paso 2: Generando variables a utilizar para el indicador
//T_Q_45_1_O1: Ciencia
//T_Q_45_2_O1: Ingeniería y Tecnología
//T_Q_45_3_O1: Otros
//			t: años
//		  Q_3: Región
//	 FEXPpers: Factor de expansión personas
***
*Creando variables con opción 1 "Le interesa"
g 		Ciencia=(T_Q_45_1_O1==1) //persona indica que le interesa la ciencia
g 		Ing_Tecnologia=(T_Q_45_2_O1==1) //persona indica que le interesa la ingeniería y la tecnología
g 	    InteresCTI=(T_Q_45_1_O1==1|T_Q_45_2_O1==1) //persona indica que le interesa la ciencia o la ingeniería y la tecnología
*Ajustando variable InteresCICI con factor de expansión
replace Ciencia = Ciencia * FEXPpers
replace Ing_Tecnologia = Ing_Tecnologia * FEXPpers
replace InteresCTI = InteresCTI * FEXPpers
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

* Paso 3: Aplicando collapse de InteresCTI por región y año 
collapse (sum) Ciencia Ing_Tecnologia InteresCTI Encuestados, by (t Region RangoEdad)
format %10.0fc Ciencia Ing_Tecnologia InteresCTI Encuestados

* Paso 4: Generando indicador
foreach var in Ciencia Ing_Tecnologia InteresCTI {
	g Personas_`var'=`var'/Encuestados //Porcentaje de personas x tipo de acceso y rango de edad/Total personas encuestadas
	format %5.3fc Personas_`var'
} 

sort t Region

export excel using "4.3 Indicadores\9.Apropiación CTCI\9.1 Indicadores de actitudes hacia CTI\APR-9.1.1 Personas interesadas CTI\1.APR-9.1.1_Intesadas CTI_calculo.xlsx", sheet("APR-1.1", modify) firstrow(variables) keepcellfmt


