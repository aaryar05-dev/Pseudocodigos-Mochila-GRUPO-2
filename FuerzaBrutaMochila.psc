Proceso MochilaFuerzaBruta
	
    Definir n, capacidad Como Entero
    Definir mascara, i Como Entero
    Definir pesoTotal, gananciaTotal Como Entero
    Definir mejorGanancia, mejorPeso Como Entero
    Definir temp Como Entero
	
    Definir peso, ganancia Como Entero
    Definir mejorPedido Como Logico
	
    Dimension peso[6]
    Dimension ganancia[6]
    Dimension mejorPedido[6]
	
    n <- 5
    capacidad <- 10
	
    peso[1] <- 2
    peso[2] <- 5
    peso[3] <- 4
    peso[4] <- 3
    peso[5] <- 6
	
    ganancia[1] <- 25
    ganancia[2] <- 60
    ganancia[3] <- 50
    ganancia[4] <- 40
    ganancia[5] <- 90
	
    mejorGanancia <- 0
    mejorPeso <- 0
	
    Escribir "================================="
    Escribir " FUERZA BRUTA - DELIVERY "
    Escribir "================================="
	
    Para mascara <- 0 Hasta 31 Hacer
		
        pesoTotal <- 0
        gananciaTotal <- 0
		
        temp <- mascara
		
        Escribir ""
        Escribir "Combinacion ", mascara
        Escribir "Pedidos incluidos:"
		
        Para i <- 1 Hasta n Hacer
			
            Si temp MOD 2 = 1 Entonces
				
                Escribir "Pedido ", i
				
                pesoTotal <- pesoTotal + peso[i]
                gananciaTotal <- gananciaTotal + ganancia[i]
				
            FinSi
			
            temp <- Trunc(temp / 2)
			
        FinPara
		
        Escribir "Peso total: ", pesoTotal
        Escribir "Ganancia total: ", gananciaTotal
		
        Si pesoTotal <= capacidad Entonces
			
            Escribir "Estado: VALIDA"
			
            Si gananciaTotal > mejorGanancia Entonces
				
                mejorGanancia <- gananciaTotal
                mejorPeso <- pesoTotal
				
                temp <- mascara
				
                Para i <- 1 Hasta n Hacer
					
                    Si temp MOD 2 = 1 Entonces
                        mejorPedido[i] <- Verdadero
                    SiNo
                        mejorPedido[i] <- Falso
                    FinSi
					
                    temp <- Trunc(temp / 2)
					
                FinPara
				
                Escribir "*** NUEVA MEJOR SOLUCION ***"
				
            FinSi
			
        SiNo
			
            Escribir "Estado: EXCEDE CAPACIDAD"
			
        FinSi
		
    FinPara
	
    Escribir ""
    Escribir "================================="
    Escribir " MEJOR SOLUCION ENCONTRADA "
    Escribir "================================="
	
    Escribir "Pedidos seleccionados:"
	
    Para i <- 1 Hasta n Hacer
		
        Si mejorPedido[i] Entonces
            Escribir "Pedido ", i
        FinSi
		
    FinPara
	
    Escribir "Peso total: ", mejorPeso
    Escribir "Ganancia maxima: ", mejorGanancia
	
FinProceso
