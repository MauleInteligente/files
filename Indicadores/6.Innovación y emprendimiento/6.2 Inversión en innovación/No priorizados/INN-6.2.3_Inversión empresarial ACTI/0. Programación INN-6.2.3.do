*************************************************************************************
*INN-9_Inversión empresarial en ACTI por tamaño
*************************************************************************************

********************************************************************
* 0. Llamando base de datos: BD34-a_ENI_GastoACTI&Ventas_2013-2022
********************************************************************
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD34_Encuesta Nacional de Innovación\BD34-a\BD procesada\BD34-a_ENI_GastoACTI&Ventas_2013-2022.dta", clear

********************************************************************
* 1) Procesando datos de Inversión en ACTI
********************************************************************
*1.1) Collapsando la base por región y año
collapse (sum) gasto_* Ventas , by(t Tamaño_Empresa)
rename Ventas Ventas_Tamaño
//Se genera variable del personal en I+D nacional 
egen gasto_Nacional= rsum(gasto_Arica-gasto_Metropolitana)
format %20.0fc gasto_Nacional
//Se genera ventas por t
by t, sort: egen double Ventas_Anuales=total(Ventas_Tamaño)
format %20.0fc Ventas_Anuales

*1.2) Renombrar las variables para reshape
**Personal en I+D
rename gasto_Arica 				GastoACTI15	
rename gasto_Tarapaca 			GastoACTI1
rename gasto_Antofagasta 		GastoACTI2
rename gasto_Atacama 			GastoACTI3
rename gasto_Coquimbo 			GastoACTI4
rename gasto_Valparaiso 		GastoACTI5
rename gasto_Ohiggins 			GastoACTI6
rename gasto_Maule 				GastoACTI7
rename gasto_Nuble 				GastoACTI16
rename gasto_Biobio 			GastoACTI8
rename gasto_Araucania 			GastoACTI9
rename gasto_LosRios 			GastoACTI14
rename gasto_LosLagos 			GastoACTI10
rename gasto_Aisen 				GastoACTI11
rename gasto_Magallanes 		GastoACTI12
rename gasto_Metropolitana 		GastoACTI13
rename gasto_Nacional			GastoACTI17

*1.3) Aplicar reshape de los datos de ancho (wide) a largo (long)
reshape long GastoACTI, i(t Tamaño_Empresa) j(Region)
format %15.0fc GastoACTI
*Asignar labels a cada región
format %02.0f Region
label values Region Regions
label	def	Regions 01 "Tarapacá" 02 "Antofagasta" 03 "Atacama" 04 "Coquimbo" 05 "Valparaíso" 06 "O'higgins" 07 "Maule" 08 "Biobío" 09 "La Araucanía" 10 "Los Lagos" 11 "Aysen" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos"15 "Arica y Parinacota" 16 "Ñuble" 17 "Nacional",	modify
tab Region

*1.4) Calcular Inversión empresarial en ACTI por cada 10mil pesos en ventas
g InversionACTI_VentasTamaño=(GastoACTI/Ventas_Tamaño)*10000
g InversionACTI_VentasAnuales=(GastoACTI/Ventas_Anuales)*10000
format %10.5fc InversionACTI_VentasTamaño InversionACTI_VentasAnuales

*1.5) Ordenar variables y observaciones
order t Region Tamaño_Empresa GastoACTI Ventas_Tamaño Ventas_Anuales InversionACTI_VentasTamaño InversionACTI_VentasAnuales
sort t Region Tamaño_Empresa

*1.6) Cruzar con la base con el PIB corriente
merge m:1 t Region using "4.2 Documentación de bases de datos\BD3_Cuentas Nacionales Anuales\BD3-1_PIB Regional\BD original\BD3-1-1 PIBRegional_PCorrientes2018_Long.dta"
/*
    Result                      Number of obs
    -----------------------------------------
    Not matched                            17
        from master                         0  (_merge==1)
        from using                         17  (_merge==2)

    Matched                               510  (_merge==3)
    -----------------------------------------
*/

drop if _merge==2
drop _merge

*1.7) Calcular Inversión empresarial en ACTI como % PIB corriente
g InversionACTI_PIB=GastoACTI/PIB
format %10.5fc InversionACTI_PIB

*1.8) Exportando los resultados a formato xlsx y csv
export excel using "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.3 Indicadores\6.Innovación y emprendimiento\6.2 Inversión en innovación\INN-6.2.9_Inversión empresarial ACTI\INN-9  Inversión empresarial ACTI x tamaño.xlsx", sheet("INN-9", modify) firstrow(variables) keepcellfmt
