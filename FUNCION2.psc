funcion consumo
FinFuncion

funcion consumo<-procesar
	Definir pisos, i Como Entero
    Definir tipo Como Cadena
    Definir horas, totalHoras Como Real
	
    totalHoras <- 0
	
    Escribir "======================================"
    Escribir "   CONTROL DE CONSUMO DE LUZ EN EDIFICIO"
    Escribir "======================================"
	
    Escribir "Ingrese la cantidad de pisos del edificio: "
    Leer pisos
	
    Para i <- 1 Hasta pisos Con Paso 1 Hacer
        Escribir "Ingrese el tipo de piso ", i, " (Oficina / VIP / Normal / Bodega): "
        Leer tipo
		
        Escribir "Ingrese las horas de consumo de luz en el piso ", i, ": "
        Leer horas
		
        totalHoras <- totalHoras + horas
		
        Si horas < 0 Entonces
            Escribir "*** Error ***: no se pueden ingresar horas negativas."
        Sino
            Si horas <= 30 Entonces
                Escribir " Piso ", i, " (", tipo, "): Consumo bajo."
            Sino
                Si horas > 30 Y horas <= 60 Entonces
                    Escribir " Piso  ", i, " (", tipo, "): Consumo normal."
                Sino
                    Si horas > 60 Y horas <= 100 Entonces
                        Escribir "Piso ", i, " (", tipo, "): Consumo alto."
                    Sino
                        Si horas > 100 Entonces
                            Escribir " Piso ", i, " (", tipo, "): No se puede utilizar, consumo excedido."
                        FinSi
                    FinSi
                FinSi
            FinSi
        FinSi
    FinPara
	
    Escribir "======================================"
    Escribir "El consumo total de horas en el edificio es: ", totalHoras
    Escribir "======================================"
	
FinFuncion

funcion resultado(consumo)
	escribir datotexto
FinFuncion
Algoritmo FUNCION2
	definir variable Como Real
	consumo
	variable<-procesar
	resultado(datotexto)
	
		FinAlgoritmo
		