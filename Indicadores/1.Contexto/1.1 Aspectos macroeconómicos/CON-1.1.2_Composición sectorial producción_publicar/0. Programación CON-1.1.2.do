*############################################################################################
* CON-2 Composición sectorial de la producción
*############################################################################################
* Paso 1: Llamando la base del PIB por actividad económica deflactado a 2023
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos"
use "BD3_Cuentas Nacionales Anuales\BD3-2_PIB Regional por Actividad\BD procesada\BD3-2_PIBRegActividad_Deflactado2023.dta", clear
**renombrando variables para generar la base transpuesta
rename Agropecuario_Def 	ProductoInternoBruto1
rename Pesca_Def 			ProductoInternoBruto2
rename Mineria_Def 			ProductoInternoBruto3
rename Manufactura_Def 		ProductoInternoBruto4
rename ServPublicos_Def 	ProductoInternoBruto5
rename Construccion_Def 	ProductoInternoBruto6
rename Comercio_Def 		ProductoInternoBruto7
rename SevTurismo_Def 		ProductoInternoBruto8
rename TranspIC_Def 		ProductoInternoBruto9
rename ServFinanzas_Def		ProductoInternoBruto10 
rename Inmuebles_Def 		ProductoInternoBruto11
rename ServPersonal_Def		ProductoInternoBruto12 
rename AdmonPublica_Def 	ProductoInternoBruto13
rename PIB_Def 				ProductoInternoBruto14
drop PIBsinMineria_Def
reshape long ProductoInternoBruto, i(t Region) j(Sector)
**Generando labels a cada categoría por sector
label values Sector Sectors
label	def	Sectors 1 "Agropecuario-silvícola" 2 "Pesca" 3 "Minería" 4 "Industria manufacturera" 5 "Electricidad, gas, agua y gestión de desechos" 6 "Construcción"  7 "Comercio" 8 "Restaurantes y hoteles" 9 "Transporte, información y comunicaciones" 10 "Servicios financieros y empresariales" 11 "Servicios de vivienda e inmobiliarios" 12 "Servicios personales" 13 "Administración pública"14 "Regional",	modify

*Paso 2: Generando producto interno bruto en millones de pesos de 2023
replace ProductoInternoBruto=ProductoInternoBruto/1000000
format %10.0fc ProductoInternoBruto
gsort t Region -ProductoInternoBruto

* Paso 3: Exportando los resultados a formato xlsx
export excel using "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.3 Indicadores\1.Contexto\1.1 Aspectos macroeconómicos\CON-2 Composición sectorial producción_publicar\CON-2 Composición sectorial de la producción.xlsx", sheet("CON-2", modify) firstrow(variables) keepcellfmt






