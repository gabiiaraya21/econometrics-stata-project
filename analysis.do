* =======================================================================================================================================================
* Econometrics Project - Household Income and Consumption in Chile
* Author: Gabriela Araya Briones
* Software: Stata
* Data: Encuesta Financier de Hogares (EFH) 2024 - Banco Central de Chile
* Description:
* This script performs data preparation, variable construction, OLS estimation, diagnostic tests and instrumental variables estimation using 2SLS.
* =======================================================================================================================================================


g consumo = gasto_m_super + gasto_m_almacen + gasto_m_agua + gasto_m_luz + gasto_m_gas + gasto_m_lena + gasto_m_internet + gasto_m_fono + gasto_m_gcomun + gasto_m_tpublico + gasto_m_bencina + gasto_m_tag + gasto_m_cmedicas + gasto_m_exmedicos + gasto_m_medicamentos  

g lnconsumo = ln(consumo)
g lnytoth = ln(ytoth)
g educ = educ_ent
g hrsmes = hr_trabajadas_ent*4
drop if hrsmes < 0

g activos = t_atoth
g tcredito = t_tbco

label define activos_lab 0 "No tiene" 1 "Si tiene", 
label values activos activos_lab

label define tcredito_lab 0 "No tiene" 1 "Si tiene", 
label values tcredito tcredito_lab

g edad = edad_ent
g edad2 = edad*edad

g ocupg =.
replace ocupg = 1 if ocuph >=0 & ocuph <=2
replace ocupg = 0 if ocuph >=3 & ocuph <=6
label define ocupg_lab 0 "3-6 ocupados por hogar" 1 "0-2 ocupados por hogar", 
label values ocupg ocupg_lab

g vivienda = reg_vp
g vivienda_ = . 
replace vivienda_ = 1 if vivienda == 3
replace vivienda_ = 2 if vivienda == 1
replace vivienda_ = 3 if vivienda == 2
replace vivienda_ = 4 if vivienda == 4
drop vivienda
g vivienda = vivienda_
drop vivienda_

label define vivienda_lab 1 "Arriendo" 2 "Propia pagada" 3 "Propia pagándose" 4 "Cedida, usufructo, etc"
label values vivienda vivienda_lab

g lnytoth_ocupg = lnytoth*ocupg

g educ_ocupg = educ*ocupg

keep consumo ytoth edad edad2 hrsmes tcredito ocupg numh activos vivienda macrozona educ lnytoth_ocupg lnconsumo lnytoth educ_ocupg

label variable consumo "Consumo total mensual del hogar"
label variable ytoth "Ingreso total mensual del hogar"
label variable macrozona "Macrozona"
label variable numh "Número de personas en el hogar"
label variable edad "Edad del entrevistado"
label variable educ "Años de educación del entrevistado"
label variable hrsmes "Horas trabajadas al mes"
label variable lnconsumo "Logaritmo natural del consumo del hogar"
label variable lnytoth "Logaritmo natual del ingreso total del hogar"
label variable edad2 "Término cuadrático de la edad"
label variable ocupg "Ocupados en el hogar agrupados"
label variable lnytoth_ocupg "Interac. entre log del ingreso y grupo de ocupados"
label variable activos "¿Tiene activos en el hogar?"
label variable tcredito "¿Tiene tarjeta de crédito bancaria?"
label variable educ_ocupg "Interac. entre educación y grupo de ocupados"
label variable vivienda "Tenencia de la vivienda"

replace consumo = -666 if missing( consumo )
drop if consumo == -666

replace ytoth = -666 if missing( ytoth )
drop if ytoth == -666
 
replace edad = -666 if missing( edad )
drop if edad == -666 

replace edad2 = -666 if missing( edad2 )
drop if edad2 == -666

replace educ = -666 if missing( educ )
drop if educ == -666

replace macrozona = -666 if missing( macrozona )
drop if macrozona == -666

replace ocupg = -666 if missing( ocupg )
drop if ocupg == -666 

replace numh = -666 if missing( numh )
drop if numh == -666

replace activos = -666 if missing( activos ) 
drop if activos == -666

replace tcredito = -666 if missing( tcredito )
drop if tcredito == -666

replace vivienda = -666 if missing( vivienda )
drop if vivienda == -666

replace lnytoth = -666 if missing( lnytoth )
drop if lnytoth == -666

replace lnconsumo = -666 if missing( lnconsumo )
drop if lnconsumo == -666

replace lnytoth_ocupg = -666 if missing( lnytoth_ocupg )
drop if lnytoth_ocupg == -666

replace hrsmes = -666 if missing( hrsmes )
drop if hrsmes == -666

replace educ_ocupg = -666 if missing( educ_ocupg )
drop if educ_ocupg == -666


reg lnconsumo lnytoth edad edad2 hrsmes tcredito ocupg numh activos i.vivienda i.macrozona lnytoth_ocupg , level (99)

vif 
estat hettest
predict errores, residuals
swilk errores
rvfplot 
label variable errores "Residuos"

reg lnconsumo lnytoth edad edad2 hrsmes tcredito ocupg numh activos i.vivienda i.macrozona lnytoth_ocupg, robust level (99)

ivregress 2sls lnconsumo (lnytoth lnytoth_ocupg = educ educ_ocupg) edad edad2 hrsmes tcredito activos ocupg numh i.vivienda i.macrozona, first robust level (99)
