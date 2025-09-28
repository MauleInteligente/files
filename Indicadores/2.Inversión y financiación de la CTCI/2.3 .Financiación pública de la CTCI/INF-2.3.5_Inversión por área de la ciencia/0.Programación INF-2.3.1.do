clear
set dp comma

import excel "C:\Users\Usuario\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD4_Financiación pública del Maule\8.Reclasificación de proyectos_OCYT\Base procesada_ajustada.xlsx", sheet("Base") firstrow clear

gen area=1 if ÁREADELACIENCIA=="Ciencias Agrícolas"
replace area=2 if ÁREADELACIENCIA=="Ciencias Médicas y de la Salud"
replace area=3 if ÁREADELACIENCIA=="Ciencias Naturales y Exactas"
replace area=4 if ÁREADELACIENCIA=="Ciencias Sociales"
replace area=5 if ÁREADELACIENCIA=="Humanidades"
replace area=6 if ÁREADELACIENCIA=="Ingeniería y Tecnología"
tab area

*Grafico 1: area y año
table area AÑODEADJUDICACIÓN , contents(sum MONTOTOTALSOLICITADOMILLONES ) row

*Grafico 1: area, agencia y año
table area ENTIDAD if AÑODEADJUDICACIÓN==2013, contents(sum MONTOTOTALSOLICITADOMILLONES ) row
table area ENTIDAD if AÑODEADJUDICACIÓN==2014, contents(sum MONTOTOTALSOLICITADOMILLONES ) row
table area ENTIDAD if AÑODEADJUDICACIÓN==2015, contents(sum MONTOTOTALSOLICITADOMILLONES ) row
table area ENTIDAD if AÑODEADJUDICACIÓN==2016, contents(sum MONTOTOTALSOLICITADOMILLONES ) row
table area ENTIDAD if AÑODEADJUDICACIÓN==2017, contents(sum MONTOTOTALSOLICITADOMILLONES ) row
table area ENTIDAD if AÑODEADJUDICACIÓN==2018, contents(sum MONTOTOTALSOLICITADOMILLONES ) row
table area ENTIDAD if AÑODEADJUDICACIÓN==2019, contents(sum MONTOTOTALSOLICITADOMILLONES ) row
table area ENTIDAD if AÑODEADJUDICACIÓN==2020, contents(sum MONTOTOTALSOLICITADOMILLONES ) row
table area ENTIDAD if AÑODEADJUDICACIÓN==2021, contents(sum MONTOTOTALSOLICITADOMILLONES ) row
table area ENTIDAD if AÑODEADJUDICACIÓN==2022, contents(sum MONTOTOTALSOLICITADOMILLONES ) row




