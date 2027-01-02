# Matematica — Classe 1ª P

Progetto modulare derivato dalla versione 0.3.

- `main.tex`: struttura delle parti e ordine dei capitoli.
- `preambolo.tex`: pacchetti, impostazioni e metadati.
- `capitoli/`: sorgenti dei nove capitoli.
- `immagini/`: figure e cartine future.

Compilare dalla radice con `make` oppure eseguire due volte `pdflatex main.tex`. Il risultato è `main.pdf`. Per le immagini usare `\includegraphics{nomefile}`; per figure TikZ future aggiungere il relativo pacchetto al preambolo.

`make clean` elimina i file ausiliari, conservando il PDF.
