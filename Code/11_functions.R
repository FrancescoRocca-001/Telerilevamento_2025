# Code to build your own functions

# nome funzione <- funzione "function" (argomenti della funzione)

somma <- function(x,y) {      #identazione e spazio prima della graffa non servono per forza
  z=x+y
  return(z)
  }

# exercise: make a new function called differenza
differenza <- function(x,y) {
  z=x-y
  return(z)
  }

mf <- function(nrow,ncol) {
  par(mfrow=c(nrow,ncol))
  }

positivo <- function(x) {          #funzione annidiata
  if(x>0) {
    print("Questo numero è positivo")
    }
  else if(x<0) {                   #else = in tutti gli altri casi (senza indicazioni tra parentesi)
    print("Questo numero è negativo")
    }
  else if(x==0) {
    print("Questo numero è stato dimenticato da Dio")
    }
  }
