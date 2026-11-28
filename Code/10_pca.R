# R code for principal component analysis
# quando calcoliamo la varianza lavoriamo su uno dei livelli che abbiamo a disposizione: quale scegliere?
# un metodo più oggettivo è l'analisi multivariata: vari tipi, la più usata in telerilevamento è la PCA

library(terra)
library(imageRy)


# facciamo una PCA e poi usiamo solo la PC1 per calcolare la variabilità (SD con moving window)
# l'altra volta abbiamo scelto noi la banda (NIR), stavolta usiamo una componente principale

im.list()

sent=im.import("sentinel.png")
sent=flip(sent)
plot(sent)

sent=c(sent[[1]],sent[[2]],sent[[3]])      #eliminiamo la quarta banda, che non porta informazioni ed entrerebbe nelle componenti principali
     #band1=NIR, band2=red, band3=green

sent_pca = im.pca(sent)       #default: 3 componenti
     # n_samples è il numero di pixel che prende per fare l'analisi (maggiore è, più tempo ci vuole): di default ne usa 100
     # la funzione restituisce la lunghezza dei nuovi assi (senza unità di misura)
tot=77+54+6       #sono diverse ogni volta perchè la procedura inizia ogni volta con un diverso campione di 100 pixel
#137
77*100/tot       #proporzione, per sapere che percentuale spiega la prima componente

sent_pca=im.pca(sent, n_samples=100000)       #aumentando il numero di campioni si stabilizza l'analisi

# la prima componente da sola spiega il 56% della variabilità totale
# anche graficamente, l'output fa vedere che la PC1 ha molta più informazione rispetto alle altre (sappiamo quale usare per calcolare la SD)


sd_pc1 = focal(sent_pca[[1]], w=c(3,3), fun="sd")
plot(sd_pc1)
     # non è molto diversa dal calcolo fatto col NIR, ma stavolta l'abbiamo scelta in modo oggettivo


pairs(sent)      #le bande 2 e 3 (red e green) sono molto correlate, il NIR molto meno
                 #siccome nel sistema ci sono bande correlate, usare la PCA è buona norma
