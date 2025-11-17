*######################################################################################################
* Marcas registradas
*######################################################################################################

* Paso 1:  Llamando base de datos BD26-1
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-2_Marcas\BD procesada\Marcas Registradas.dta"

* Salida
tab t_Grant ApplicantRegion //número de marcas por región y año


**********************************************************************************************
*1. Clases de marcas registradas
**********************************************************************************************
*1.1. 10 principales clases de marcas registradas 2013-2023
*************************************************************
* Paso 1:  Llamando base de datos BD26-1
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-2_Marcas\BD procesada\Marcas Registradas.dta"
* Filtrando variable de interés para el indicador
keep t_Grant ApplicantRegion NizaAreas1 NizaAreas2 NizaAreas3 NizaAreas4 NizaAreas5 NizaAreas6 NizaAreas7 NizaAreas8 NizaAreas9 NizaAreas10 NizaAreas11 NizaAreas12 NizaAreas13 NizaAreas14 NizaAreas15 NizaAreas16 NizaAreas17 NizaAreas18 NizaAreas19 NizaAreas20 NizaAreas21 NizaAreas22 NizaAreas23 NizaAreas24 NizaAreas25 NizaAreas26 NizaAreas27 NizaAreas28 NizaAreas29 NizaAreas30 NizaAreas31 NizaAreas32 NizaAreas33 NizaAreas34 NizaAreas35 NizaAreas36 NizaAreas37 NizaAreas38 NizaAreas39 NizaAreas40 NizaAreas41 NizaAreas42 NizaAreas43 NizaAreas44 NizaAreas45
**eliminando años fuera del rango de interés
drop if t_Grant<2013

*Paso 2: Generando marcas registradas y marcas Multiclase
*Aplicando collapse por región
collapse (sum) NizaAreas1 NizaAreas2 NizaAreas3 NizaAreas4 NizaAreas5 NizaAreas6 NizaAreas7 NizaAreas8 NizaAreas9 NizaAreas10 NizaAreas11 NizaAreas12 NizaAreas13 NizaAreas14 NizaAreas15 NizaAreas16 NizaAreas17 NizaAreas18 NizaAreas19 NizaAreas20 NizaAreas21 NizaAreas22 NizaAreas23 NizaAreas24 NizaAreas25 NizaAreas26 NizaAreas27 NizaAreas28 NizaAreas29 NizaAreas30 NizaAreas31 NizaAreas32 NizaAreas33 NizaAreas34 NizaAreas35 NizaAreas36 NizaAreas37 NizaAreas38 NizaAreas39 NizaAreas40 NizaAreas41 NizaAreas42 NizaAreas43 NizaAreas44 NizaAreas45, by (ApplicantRegion)
*Transponiendo la variable Niza áreas
reshape long NizaAreas, i(ApplicantRegion) j(AreasNiza)
rename NizaAreas TotalMarcas2013_2023

*Paso 3: Ajustando base con variables de interés
*Generando labels a cada categoría por áreas Niza
label values AreasNiza AreasNizas
label	def	AreasNizas 1 "(1) Productos químicos para la industria, la ciencia y la fotografía" 2 "(2) Pinturas, barnices, lacas; productos contra la herrumbre y el deterioro de la madera" 3 "(3) Productos cosméticos y preparaciones de tocador no medicinales; dentífricos no medicinales" 4 "(4) Aceites y grasas para uso industrial, ceras; lubricantes; compuestos para absorber, rociar y asentar el polvo" 5 "(5) Productos farmacéuticos, preparaciones para uso médico y veterinario; productos higiénicos y sanitarios para uso médico" 6 "(6) Metales comunes y sus aleaciones, menas; materiales de construcción metálicos; construcciones transportables metálicas; cables e hilos metálicos no eléctricos"  7 "(7) Máquinas, máquinas herramientas y herramientas mecánicas; motores, excepto motores para vehículos terrestres" 8 "(8) Herramientas e instrumentos de mano que funcionan manualmente; artículos de cuchillería, tenedores y cucharas; armas blancas; maquinillas de afeitar" 9 "(9) Aparatos e instrumentos científicos, de investigación, de navegación, geodésicos, fotográficos, cinematográficos, audiovisuales, ópticos, de pesaje, de medición, de señalización, de detección, de pruebas, de inspección, de salvamento y de enseñanza" 10 "(10) Aparatos e instrumentos quirúrgicos, médicos, odontológicos y veterinarios; miembros, ojos y dientes artificiales" 11 "(11) Aparatos e instalaciones de iluminación, calefacción, enfriamiento, producción de vapor, cocción, secado, ventilación y distribución de agua, así como instalaciones sanitarias" 12 "(12) Vehículos; aparatos de locomoción terrestre, aérea o acuática" 13 "(13) Armas de fuego; municiones y proyectiles; explosivos; fuegos artificiales" 14 "(14) Metales preciosos y sus aleaciones; artículos de joyería, piedras preciosas y semipreciosas; artículos de relojería e instrumentos cronométricos" 15 "(15) Instrumentos musicales; atriles para partituras y soportes para instrumentos musicales; batutas" 16 "(16) Papel y cartón; productos de imprenta; material de encuadernación; fotografías; artículos de papelería y artículos de oficina, excepto muebles" 17 "(17) Caucho, gutapercha, goma, amianto y mica en bruto o semielaborados, así como sucedáneos de estos materiales" 18 "(18) Cuero y cuero de imitación; pieles de animales; artículos de equipaje y bolsas de transporte; paraguas y sombrillas; bastones; fustas, arneses y artículos de guarnicionería; collares, correas y ropa para animales" 19 "(19) Materiales de construcción no metálicos; tuberías rígidas no metálicas para la construcción; asfalto, pez, alquitrán y betún; construcciones transportables no metálicas; monumentos no metálicos" 20 "(20) Muebles, espejos, marcos; contenedores no metálicos de almacenamiento o transporte; hueso, cuerno, ballena o nácar, en bruto o semielaborados; conchas; espuma de mar; ámbar amarillo" 21 "(21) Utensilios y recipientes para uso doméstico y culinario; utensilios de cocina y vajilla, excepto tenedores, cuchillos y cucharas" 22 "(22) Cuerdas y cordeles; redes; tiendas de campaña y lonas; toldos de materias textiles o sintéticas; velas de navegación; sacos para el transporte y almacenamiento de mercancías a granel" 23 "(23) Hilos e hilados para uso textil" 24 "(24) Tejidos y sus sucedáneos; ropa de hogar; cortinas de materias textiles o de materias plásticas" 25 "(25) Prendas de vestir, calzado, artículos de sombrerería" 26 "(26) Encajes, cordones y bordados, así como cintas y lazos de mercería; botones, ganchos y ojetes, alfileres y agujas; flores artificiales; adornos para el cabello; cabello postizo" 27 "(27) Alfombras, felpudos, esteras y esterillas, linóleo y otros revestimientos de suelos; tapices murales que no sean de materias textiles" 28 "(28) Juegos y juguetes; aparatos de videojuegos; artículos de gimnasia y deporte; adornos para árboles de Navidad" 29 "(29) Carne, pescado, carne de ave y carne de caza; extractos de carne; frutas y verduras, hortalizas y legumbres en conserva, congeladas, secas y cocidas" 30 "(30) Café, té, cacao y sus sucedáneos; arroz, pastas alimenticias y fideos; tapioca y sagú; harinas y preparaciones a base de cereales" 31 "(31) Productos agrícolas, acuícolas, hortícolas y forestales en bruto y sin procesar; granos y semillas en bruto o sin procesar" 32 "(32) Cervezas; bebidas sin alcohol; aguas minerales y carbonatadas; bebidas a base de frutas y zumos de frutas; siropes y otras preparaciones para elaborar bebidas sin alcohol" 33 "(33) Bebidas alcohólicas, excepto cervezas; preparaciones alcohólicas para elaborar bebidas" 34 "(34) Tabaco y sucedáneos del tabaco; cigarrillos y puros; cigarrillos electrónicos y vaporizadores bucales para fumadores; artículos para fumadores; cerillas" 35 "(35) Publicidad; gestión, organización y administración de negocios comerciales; trabajos de oficina" 36 "(36) Servicios financieros, monetarios y bancarios; servicios de seguros; servicios inmobiliarios" 37 "(37) Servicios de construcción; servicios de instalación y reparación; extracción minera, perforación de gas y de petróleo" 38 "(38) Servicios de telecomunicaciones" 39 "(39) Transporte; embalaje y almacenamiento de mercancías; organización de viajes" 40 "(40) Tratamiento de materiales; reciclaje de residuos y desechos; purificación del aire y tratamiento del agua; servicios de impresión; conservación de alimentos y bebidas" 41 "(41) Educación; formación; servicios de entretenimiento; actividades deportivas y culturales" 42 "(42) Servicios científicos y tecnológicos, así como servicios de investigación y diseño conexos; servicios de análisis industrial, investigación industrial y diseño industrial; control de calidad y servicios de autenticación; diseño y desarrollo de hardware y software" 43 "(43) Servicios de restauración (alimentación); hospedaje temporal" 44 "(44) Servicios médicos; servicios veterinarios; tratamientos de higiene y de belleza para personas o animales; servicios de agricultura, acuicultura, horticultura y silvicultura" 45 "(45) Servicios jurídicos; servicios de seguridad para la protección física de bienes materiales y personas; servicios de clubes de encuentro, servicios de redes sociales en línea; servicios funerarios; cuidado de niños a domicilio",	modify

**eliminando categoría de "No residentes" y "Sin identificar"
drop if ApplicantRegion==18|ApplicantRegion==99

* Paso 4: Generando el identificador de los 3 primeros aplicantes (con mayor cantidad de patentes) por año, región
***Ordenar observaciones de Patentes_Invencion_Total de manera descendente 
gsort ApplicantRegion -TotalMarcas2013_2023

*Crear variable auxiliar que detecta cambios dentro del grupo
gen RankNiza = TotalMarcas2013_2023 != TotalMarcas2013_2023[_n-1]
replace RankNiza = 1 if _n == 1 | ApplicantRegion != ApplicantRegion[_n-1]

*Calcular ranking denso acumulado dentro del grupo, respetando el orden actual
by ApplicantRegion: replace RankNiza = sum(RankNiza)

*Filtrar los aplicantes con los tres principales apliciantes 
keep if RankNiza<=10

* Paso 5: Exportando los resultados a formato xlsx
export excel using "4.3 Indicadores\7.Propiedad Intelectual\7.2 Registros de Marcas\PRO-7.2.1_Registros de marcas_publicar\1. PRO-7.2.1_calculo.xlsx", sheet("PRO-7.2.1_Reg_pples_ÁreasNiza", modify) firstrow(variables) keepcellfmt



************************************************************************
*1.2. Marcas registradas en la Región del Maule según Clasificación NIZA
************************************************************************
* Paso 1:  Llamando base de datos BD26-1
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-2_Marcas\BD procesada\Marcas Registradas.dta"
* Filtrando variable de interés para el indicador
keep t_Grant ApplicantRegion NizaAreas1 NizaAreas2 NizaAreas3 NizaAreas4 NizaAreas5 NizaAreas6 NizaAreas7 NizaAreas8 NizaAreas9 NizaAreas10 NizaAreas11 NizaAreas12 NizaAreas13 NizaAreas14 NizaAreas15 NizaAreas16 NizaAreas17 NizaAreas18 NizaAreas19 NizaAreas20 NizaAreas21 NizaAreas22 NizaAreas23 NizaAreas24 NizaAreas25 NizaAreas26 NizaAreas27 NizaAreas28 NizaAreas29 NizaAreas30 NizaAreas31 NizaAreas32 NizaAreas33 NizaAreas34 NizaAreas35 NizaAreas36 NizaAreas37 NizaAreas38 NizaAreas39 NizaAreas40 NizaAreas41 NizaAreas42 NizaAreas43 NizaAreas44 NizaAreas45
**eliminando años fuera del rango de interés
drop if t_Grant<2013
keep if ApplicantRegion==7

*Paso 2: Generando marcas registradas y marcas Multiclase
*Aplicando collapse por región
collapse (sum) NizaAreas1 NizaAreas2 NizaAreas3 NizaAreas4 NizaAreas5 NizaAreas6 NizaAreas7 NizaAreas8 NizaAreas9 NizaAreas10 NizaAreas11 NizaAreas12 NizaAreas13 NizaAreas14 NizaAreas15 NizaAreas16 NizaAreas17 NizaAreas18 NizaAreas19 NizaAreas20 NizaAreas21 NizaAreas22 NizaAreas23 NizaAreas24 NizaAreas25 NizaAreas26 NizaAreas27 NizaAreas28 NizaAreas29 NizaAreas30 NizaAreas31 NizaAreas32 NizaAreas33 NizaAreas34 NizaAreas35 NizaAreas36 NizaAreas37 NizaAreas38 NizaAreas39 NizaAreas40 NizaAreas41 NizaAreas42 NizaAreas43 NizaAreas44 NizaAreas45, by (ApplicantRegion t_Grant)
*Transponiendo la variable Niza áreas
reshape long NizaAreas, i(ApplicantRegion t_Grant) j(AreasNiza)
rename NizaAreas TotalMarcas
**Calculando descriptivas areas NIZA y año
table AreasNiza t, stat(sum TotalMarcas)

*Paso 3: Ajustando base con variables de interés
*Generando labels a cada categoría por áreas Niza
label values AreasNiza AreasNizas
label	def	AreasNizas 1 "(1) Productos químicos para la industria, la ciencia y la fotografía" 2 "(2) Pinturas, barnices, lacas; productos contra la herrumbre y el deterioro de la madera" 3 "(3) Productos cosméticos y preparaciones de tocador no medicinales; dentífricos no medicinales" 4 "(4) Aceites y grasas para uso industrial, ceras; lubricantes; compuestos para absorber, rociar y asentar el polvo" 5 "(5) Productos farmacéuticos, preparaciones para uso médico y veterinario; productos higiénicos y sanitarios para uso médico" 6 "(6) Metales comunes y sus aleaciones, menas; materiales de construcción metálicos; construcciones transportables metálicas; cables e hilos metálicos no eléctricos"  7 "(7) Máquinas, máquinas herramientas y herramientas mecánicas; motores, excepto motores para vehículos terrestres" 8 "(8) Herramientas e instrumentos de mano que funcionan manualmente; artículos de cuchillería, tenedores y cucharas; armas blancas; maquinillas de afeitar" 9 "(9) Aparatos e instrumentos científicos, de investigación, de navegación, geodésicos, fotográficos, cinematográficos, audiovisuales, ópticos, de pesaje, de medición, de señalización, de detección, de pruebas, de inspección, de salvamento y de enseñanza" 10 "(10) Aparatos e instrumentos quirúrgicos, médicos, odontológicos y veterinarios; miembros, ojos y dientes artificiales" 11 "(11) Aparatos e instalaciones de iluminación, calefacción, enfriamiento, producción de vapor, cocción, secado, ventilación y distribución de agua, así como instalaciones sanitarias" 12 "(12) Vehículos; aparatos de locomoción terrestre, aérea o acuática" 13 "(13) Armas de fuego; municiones y proyectiles; explosivos; fuegos artificiales" 14 "(14) Metales preciosos y sus aleaciones; artículos de joyería, piedras preciosas y semipreciosas; artículos de relojería e instrumentos cronométricos" 15 "(15) Instrumentos musicales; atriles para partituras y soportes para instrumentos musicales; batutas" 16 "(16) Papel y cartón; productos de imprenta; material de encuadernación; fotografías; artículos de papelería y artículos de oficina, excepto muebles" 17 "(17) Caucho, gutapercha, goma, amianto y mica en bruto o semielaborados, así como sucedáneos de estos materiales" 18 "(18) Cuero y cuero de imitación; pieles de animales; artículos de equipaje y bolsas de transporte; paraguas y sombrillas; bastones; fustas, arneses y artículos de guarnicionería; collares, correas y ropa para animales" 19 "(19) Materiales de construcción no metálicos; tuberías rígidas no metálicas para la construcción; asfalto, pez, alquitrán y betún; construcciones transportables no metálicas; monumentos no metálicos" 20 "(20) Muebles, espejos, marcos; contenedores no metálicos de almacenamiento o transporte; hueso, cuerno, ballena o nácar, en bruto o semielaborados; conchas; espuma de mar; ámbar amarillo" 21 "(21) Utensilios y recipientes para uso doméstico y culinario; utensilios de cocina y vajilla, excepto tenedores, cuchillos y cucharas" 22 "(22) Cuerdas y cordeles; redes; tiendas de campaña y lonas; toldos de materias textiles o sintéticas; velas de navegación; sacos para el transporte y almacenamiento de mercancías a granel" 23 "(23) Hilos e hilados para uso textil" 24 "(24) Tejidos y sus sucedáneos; ropa de hogar; cortinas de materias textiles o de materias plásticas" 25 "(25) Prendas de vestir, calzado, artículos de sombrerería" 26 "(26) Encajes, cordones y bordados, así como cintas y lazos de mercería; botones, ganchos y ojetes, alfileres y agujas; flores artificiales; adornos para el cabello; cabello postizo" 27 "(27) Alfombras, felpudos, esteras y esterillas, linóleo y otros revestimientos de suelos; tapices murales que no sean de materias textiles" 28 "(28) Juegos y juguetes; aparatos de videojuegos; artículos de gimnasia y deporte; adornos para árboles de Navidad" 29 "(29) Carne, pescado, carne de ave y carne de caza; extractos de carne; frutas y verduras, hortalizas y legumbres en conserva, congeladas, secas y cocidas" 30 "(30) Café, té, cacao y sus sucedáneos; arroz, pastas alimenticias y fideos; tapioca y sagú; harinas y preparaciones a base de cereales" 31 "(31) Productos agrícolas, acuícolas, hortícolas y forestales en bruto y sin procesar; granos y semillas en bruto o sin procesar" 32 "(32) Cervezas; bebidas sin alcohol; aguas minerales y carbonatadas; bebidas a base de frutas y zumos de frutas; siropes y otras preparaciones para elaborar bebidas sin alcohol" 33 "(33) Bebidas alcohólicas, excepto cervezas; preparaciones alcohólicas para elaborar bebidas" 34 "(34) Tabaco y sucedáneos del tabaco; cigarrillos y puros; cigarrillos electrónicos y vaporizadores bucales para fumadores; artículos para fumadores; cerillas" 35 "(35) Publicidad; gestión, organización y administración de negocios comerciales; trabajos de oficina" 36 "(36) Servicios financieros, monetarios y bancarios; servicios de seguros; servicios inmobiliarios" 37 "(37) Servicios de construcción; servicios de instalación y reparación; extracción minera, perforación de gas y de petróleo" 38 "(38) Servicios de telecomunicaciones" 39 "(39) Transporte; embalaje y almacenamiento de mercancías; organización de viajes" 40 "(40) Tratamiento de materiales; reciclaje de residuos y desechos; purificación del aire y tratamiento del agua; servicios de impresión; conservación de alimentos y bebidas" 41 "(41) Educación; formación; servicios de entretenimiento; actividades deportivas y culturales" 42 "(42) Servicios científicos y tecnológicos, así como servicios de investigación y diseño conexos; servicios de análisis industrial, investigación industrial y diseño industrial; control de calidad y servicios de autenticación; diseño y desarrollo de hardware y software" 43 "(43) Servicios de restauración (alimentación); hospedaje temporal" 44 "(44) Servicios médicos; servicios veterinarios; tratamientos de higiene y de belleza para personas o animales; servicios de agricultura, acuicultura, horticultura y silvicultura" 45 "(45) Servicios jurídicos; servicios de seguridad para la protección física de bienes materiales y personas; servicios de clubes de encuentro, servicios de redes sociales en línea; servicios funerarios; cuidado de niños a domicilio",	modify

**Calculando descriptivas areas NIZA y año
table AreasNiza t, stat(sum TotalMarcas)

* Paso 5: Exportando los resultados a formato xlsx
export excel using "4.3 Indicadores\7.Propiedad Intelectual\7.2 Registros de Marcas\PRO-7.2.1_Registros de marcas_publicar\1. PRO-7.2.1_calculo.xlsx", sheet("PRO-7.2.1_Maule_ÁreasNiza", modify) firstrow(variables) keepcellfmt





**********************************************************************************************
*2. Calculo marcas Multiclase por región
**********************************************************************************************
* Paso 1:  Llamando base de datos BD26-1
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-2_Marcas\BD procesada\Marcas Registradas.dta"
* Filtrando variable de interés para el indicador
keep t_Grant ApplicantRegion Marcas_Multiclase

*Paso 2: Generando marcas registradas y marcas Multiclase
*Aplicando collapse por región, año 
collapse (sum) Marcas_Multiclase, by (t_Grant ApplicantRegion)

*Paso 3: Ajustando base con variables de interés
**eliminando años fuera del rango de interés
drop if t_Grant<2013
**eliminando categoría de "No residentes" y "Sin identificar"
drop if ApplicantRegion==18|ApplicantRegion==99

* Paso 4: Exportando los resultados a formato xlsx
export excel using "4.3 Indicadores\7.Propiedad Intelectual\7.2 Registros de Marcas\PRO-7.2.1_Registros de marcas_publicar\1. PRO-7.2.1_calculo.xlsx", sheet("PRO-7.2.1_Reg_MarcasMulticlase", modify) firstrow(variables) keepcellfmt

