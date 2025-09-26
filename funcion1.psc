Funcion mensaje 
	escribir "        SENSORES"
FinFuncion

funcion datotexto<-procesar
	Definir n, i Como Entero
    Definir temp, minTemp, maxTemp Como Real
    Definir fueraRango Como Entero
	
    Escribir "======================================"
    Escribir "   MONITOREO DE TEMPERATURA EN CASA   "
    Escribir "======================================"
	
    Escribir "Ingrese la cantidad de habitaciones a evaluar: "
    Leer n
	
    Escribir "Ingrese la temperatura mínima aceptada: "
    Leer minTemp
    Escribir "Ingrese la temperatura máxima aceptada: "
    Leer maxTemp
	
    fueraRango <- 0
	
    Para i <- 1 Hasta n Con Paso 1 Hacer
        Escribir "Ingrese la temperatura de la habitación ", i, ": "
        Leer temp
		
        Si temp < minTemp O temp > maxTemp Entonces
            Escribir "¡ Alerta: La habitación! ", i, " tiene temperatura fuera del rango (", temp, "°C)."
            fueraRango <- fueraRango + 1
        SiNo
            Escribir " La habitación ", i, " está dentro del rango permitido."
        FinSi
    FinPara
	
    Escribir "======================================"
    Escribir "Habitaciones evaluadas: ", n
    Escribir "Habitaciones fuera de rango: ", fueraRango
    Escribir "======================================"
FinFuncion

	
	funcion mostrarresultado(datotexto)
		escribir datotexto
FinFuncion

Algoritmo FUNCION1
	definir resultado como real 
	mensaje 
	resultado<-procesar
	mostrarresultado(resultado)
		FinAlgoritmo
		