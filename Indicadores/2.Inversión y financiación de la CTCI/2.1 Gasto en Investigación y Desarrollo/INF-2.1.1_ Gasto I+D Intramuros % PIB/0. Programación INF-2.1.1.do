*************************************************************************************
*GAS-1_Gasto en I+D intramuros con respecto al PIB
*************************************************************************************

********************************************************************
* 0. Llamando base de datos: BD1_Gasto&PersonalI+D_2013-2022
********************************************************************
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD1_Encuesta Gasto y Personal I+D\BD procesada\BD1_Gasto&PersonalI+D_2013-2022.dta", clear

********************************************************************
* 1) Tratando datos del gasto en I+D intramuros
********************************************************************
*1.1) Calculando el gasto en I+D intramuros en miles de pesos por región (% región*TOTAL GASTO INTRAMURO EN I+D)
*Año 2022
g GastoIDIntram_Arica			= (c3039/100) * c3020
g GastoIDIntram_Tarapaca		= (c3040/100) * c3020
g GastoIDIntram_Antofagasta		= (c3041/100) * c3020
g GastoIDIntram_Atacama			= (c3042/100) * c3020	
g GastoIDIntram_Coquimbo		= (c3043/100) * c3020
g GastoIDIntram_Valparaiso		= (c3044/100) * c3020			
g GastoIDIntram_Ohiggins		= (c3045/100) * c3020				
g GastoIDIntram_Maule			= (c3046/100) * c3020
g GastoIDIntram_Nuble			= (c3140/100) * c3020
g GastoIDIntram_Biobio			= (c3047/100) * c3020
g GastoIDIntram_Araucania		= (c3048/100) * c3020
g GastoIDIntram_LosRios			= (c3049/100) * c3020
g GastoIDIntram_LosLagos		= (c3050/100) * c3020
g GastoIDIntram_Aisen			= (c3051/100) * c3020
g GastoIDIntram_Magallanes		= (c3052/100) * c3020		
g GastoIDIntram_Metropolitana	= (c3053/100) * c3020	
g GastoIDIntram_Extranjero 		= (c3138/100) * c3020	

*1.2) Calculando el gasto en I+D intramuros con factor de expanción por región y en pesos
foreach var in Arica Tarapaca Antofagasta Atacama Coquimbo Valparaiso Ohiggins Maule Nuble Biobio Araucania LosRios LosLagos Aisen Magallanes Metropolitana Extranjero {
	replace GastoIDIntram_`var'= (GastoIDIntram_`var'*1000) if t<=2020
	replace GastoIDIntram_`var'= (GastoIDIntram_`var'*factor_expansion)*1000 if t>=2021
		format %20.0fc GastoIDIntram_`var'
}


********************************************************************
* 2) Procesando datos del gasto en I+D intramuros
********************************************************************
*2.1) Collapsando la base por región y año
collapse (sum) GastoIDIntram_*, by(t)
//Se genera variable del gasto en I+D intramuros nacional 
egen GastoIDIntram_Nacional= rsum(GastoIDIntram_Arica-GastoIDIntram_Metropolitana)
format %20.0fc GastoIDIntram_Nacional

*2.2) Renombrar las variables para reshape
**Gasto en I+D intramuros
rename GastoIDIntram_Arica			GastoIDIntramuros15
rename GastoIDIntram_Tarapaca		GastoIDIntramuros1
rename GastoIDIntram_Antofagasta	GastoIDIntramuros2	
rename GastoIDIntram_Atacama		GastoIDIntramuros3	
rename GastoIDIntram_Coquimbo		GastoIDIntramuros4
rename GastoIDIntram_Valparaiso		GastoIDIntramuros5
rename GastoIDIntram_Ohiggins		GastoIDIntramuros6
rename GastoIDIntram_Maule			GastoIDIntramuros7
rename GastoIDIntram_Nuble			GastoIDIntramuros16
rename GastoIDIntram_Biobio			GastoIDIntramuros8
rename GastoIDIntram_Araucania		GastoIDIntramuros9
rename GastoIDIntram_LosRios		GastoIDIntramuros14	
rename GastoIDIntram_LosLagos		GastoIDIntramuros10
rename GastoIDIntram_Aisen			GastoIDIntramuros11
rename GastoIDIntram_Magallanes		GastoIDIntramuros12
rename GastoIDIntram_Metropolitana	GastoIDIntramuros13
rename GastoIDIntram_Nacional 		GastoIDIntramuros17	
rename GastoIDIntram_Extranjero 	GastoIDIntramuros18	

*2.3) Aplicar reshape de los datos de ancho (wide) a largo (long)
reshape long GastoIDIntramuros, i(t) j(Region)
*Asignar labels a cada región
format %02.0f Region
label values Region Regions
label	def	Regions 01 "Tarapacá" 02 "Antofagasta" 03 "Atacama" 04 "Coquimbo" 05 "Valparaíso" 06 "O'higgins" 07 "Maule" 08 "Biobío" 09 "La Araucanía" 10 "Los Lagos" 11 "Aysen" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos"15 "Arica y Parinacota" 16 "Ñuble" 17 "Nacional" 18 "Extranjero",	modify
tab Region


********************************************************************
* 3) Calculando gasto en I+D intramuros con respecto al PIB
********************************************************************
*3.1) Cruzando gasto con base del PIB regional a precios corrientes
merge 1:1 t Region using "4.2 Documentación de bases de datos\BD3_Cuentas Nacionales Anuales\BD3-1_PIB Regional\BD original\BD3-1-1 PIBRegional_PCorrientes2018_Long.dta"
/*
    Result                      Number of obs
    -----------------------------------------
    Not matched                            27
        from master                        10  (_merge==1)
        from using                         17  (_merge==2)

    Matched                               170  (_merge==3)
    -----------------------------------------
*/
//Se elimina la información restante con missing
drop if _merge!=3
drop _merge
rename PIB PIBCorriente

*3.2) Generando I+D intramuros como % del PIB regional a precios corrientes
g GastoIDIntramuros_PIBCorriente= GastoIDIntramuros/PIBCorriente
format %10.5fc GastoIDIntramuros_PIBCorriente

*3.3) Exportando los resultados a formato xlsx y csv
export excel using "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.3 Indicadores\2.Inversión y financiación de la CTCI\2.1 Intensidad de la inversión\GAS-1 Gasto I+D Intramuros % PIB\1. GAS-1 Gasto I+D Intramuros % PIB_calculo.xlsx", sheet("GAS-1", modify) firstrow(variables) keepcellfmt









