Proceso MainProgramacionDinamica
    Definir n, capacidadMaxima, f, c Como Entero;
    Definir opcion1, opcion2 Como Entero;
    Definir pesos, ganancias, dp Como Entero;
    
    Definir filaActual, colActual, pesoTotal Como Entero;
    n <- 5;
    capacidadMaxima <- 10;
    
    Dimension pesos[6], ganancias[6];
    pesos[1]<-2; ganancias[1]<-25;
    pesos[2]<-5; ganancias[2]<-60;
    pesos[3]<-4; ganancias[3]<-50;
    pesos[4]<-3; ganancias[4]<-40;
    pesos[5]<-6; ganancias[5]<-90;
    
    Dimension dp[6, 11]; 
    
    Para f<-0 Hasta n Con Paso 1 Hacer
        Para c<-0 Hasta capacidadMaxima Con Paso 1 Hacer
            
            Si f == 0 O c == 0 Entonces
                dp[f, c] <- 0;
            Sino
                Si pesos[f] <= c Entonces
                    opcion1 <- dp[f-1, c]; 
                    opcion2 <- ganancias[f] + dp[f-1, c - pesos[f]]; 
                    
                    Si opcion1 > opcion2 Entonces
                        dp[f, c] <- opcion1;
                    Sino
                        dp[f, c] <- opcion2;
                    FinSi
                Sino
                    dp[f, c] <- dp[f-1, c];
                FinSi
            FinSi
            
        FinPara
    FinPara
    
    Escribir "========================================";
    Escribir " ALGORITMO: Programacion Dinamica";
    Escribir "========================================";
    Escribir "Pedidos seleccionados:";
    
    pesoTotal <- 0;
    filaActual <- n; 
    colActual <- capacidadMaxima; 
    
    Mientras filaActual > 0 Y colActual > 0 Hacer
        Si dp[filaActual, colActual] <> dp[filaActual - 1, colActual] Entonces
            Escribir "Pedido ", filaActual;
            pesoTotal <- pesoTotal + pesos[filaActual]; 
            colActual <- colActual - pesos[filaActual]; 
        FinSi
        
        filaActual <- filaActual - 1; 
    FinMientras
    
    Escribir "----------------------------------------";
    Escribir "Peso total: ", pesoTotal;
    Escribir "La ganancia maxima posible es: S/.", dp[n, capacidadMaxima];
    Escribir "========================================";
    
FinProceso
