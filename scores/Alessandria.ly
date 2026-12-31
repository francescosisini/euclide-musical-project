\version "2.22.1"
\include "predefined-guitar-fretboards.ly"

\header {
  title = "Alessandria"
  subtitle = "Euclide"
  composer = "Franceso Sisini"
  %arranger = "Valentina Sisini, Matteo Braiato"
  tagline = \markup {
    
    \center-column {
      \epsfile #Y #15 # "edizionitradizionali.eps"
      \tiny \line {
      "© 2026 Edizioni Tradizionali — "
      "CC BY 4.0 — "
      \with-url #"https://creativecommons.org/licenses/by/4.0/" "creativecommons.org/licenses/by/4.0"
      }
      \small \line { \with-url #"https://github.com/francescosisini/Cnot-Franchise" "https://github.com/francescosisini/Cnot-Franchise" }
      \tiny \line {
      "Testo rifinito con ChatGPT, audio Suno, trascrizione e arrangiamento degli autori."
    }
      \small \italic "Music engraving by LilyPond"
      
    }
    
  }
}

license = \markup {
  \center-column {
    \small "© 2026 Edizioni Tradizionali — Creative Commons Attribution 4.0 International (CC BY 4.0)"
    \small \with-url #"https://creativecommons.org/licenses/by/4.0/"
           "https://creativecommons.org/licenses/by/4.0/"
  }
}

\paper {
  tagline = \markup {
    \tiny \line {
      "© 2025 Edizioni Tradizionali — "
      "CC BY 4.0 — "
      \with-url #"https://creativecommons.org/licenses/by/4.0/" "creativecommons.org/licenses/by/4.0"
      " — Testo rifinito con ChatGPT, audio Suno, trascrizione e arrangiamento degli autori."
    }
  }
}

\paper {
  oddHeaderMarkup = \markup {
    %\fill-line { \null \epsfile #Y #8 #"qrcode.eps" }  % header dx
  }
}
\paper {
  #(define fonts
    (set-global-fonts
      #:music "emmentaler"
      #:brace "emmentaler"
      #:factor (/ staff-height pt 23)
    ))
}

global = { \key c \minor \time 4/4 }

% --- SEZIONI ---

testo = \lyricmode {
Par -- ti -- rò e ab -- ban -- do -- ne -- rò

i com -- pa -- gni_in -- cre -- du -- li che mi vo -- glion be -- ne,
e il mi -- o ma -- e -- stro che at -- ten -- to trat -- tie -- ne
pa -- ro -- le d’a -- mo -- re per me sen -- za cuo -- re.
O -- ra_ho de -- ci -- so: de -- vo par -- ti -- re.
Per A -- les -- san -- dri -- a.


A_Ci -- re -- ne mi_a -- spet -- ta uno stu -- dio in -- com -- piu -- to,
ma_pas -- sa -- re vi -- a ter -- ra sa -- reb -- be assai ardi -- to.
Una co -- lo -- nia lon -- ta -- na, ma for -- se lì pos -- so
tro -- va -- re le trac -- ce la -- scia -- te da Eudos -- so.


Da Me -- ga -- ra la rot -- ta la si può dir si -- cu -- ra.
Viag -- gian -- do per ma -- re, che pur fa pa -- u -- ra,
af -- fron -- ta -- re_il de -- ser -- to sa -- reb -- be ir -- re -- a -- le.
È_un por -- to lon -- ta -- no a_cui de -- vo ar -- ri -- va -- re:
di A -- les -- san -- dri -- a.


Il cie -- lo è puli -- to dai ven -- ti e -- te -- si,
l’a -- ria è leg -- ge -- ra, si può re -- spi -- ra -- re.
È_un cli -- ma di -- ver -- so dal con -- ti -- nen -- ta -- le:
o -- do -- re di ma -- re, di pie -- tra e papi -- ro,
ad A -- les -- san -- dria.
}
melodiaVoce = \relative g' {
  \global
  %d4 a8 d4  a8 	d8 c |
  %bes4. g4. r4	|
  \override NoteHead.style = #'cross
  c16 c  c r c  r  c c  c  c c r r 4| \break
 
  % Ritorno al canto
  \revert NoteHead.style
  c4 g8 c d ees16 d c4|
  f4 d8 f  d  ees8. c8.
  c4 g8 c d ees16 d c4|
  f4 d8 f  d  ees16 ees16 g8. r16
  g8 aes8 aes4 g8 f f4 
  f8 g g4 f8 ees ees4
  f8 f4 ees8 d8 d4 r8
  ees8 ees4 d8 c c4 r8
   c8 d ees f4 g8 g4~ 
   g4 r4 r2 \break
 
 %-------------
 
    \tuplet 3/2 { c,8 d ees }  \tuplet 3/2 {d c d} % a cirene...
  \tuplet 3/2 {c bes d} \tuplet 3/2 {c bes c~} c8 g4 r8 r2 |
  
    \tuplet 3/2 { c8 d ees }  \tuplet 3/2 {d c d} % ma passare
  \tuplet 3/2 {c bes d} \tuplet 3/2 {c bes c} g'4 r4 r2 |
  
  
   \tuplet 3/2 { g8 aes bes }  \tuplet 3/2 {aes g aes} % una colonia..
  \tuplet 3/2 {g f g} \tuplet 3/2 {f ees f~} f8 d4 r8 r2 |
  
    \tuplet 3/2 { d8 ees f }  \tuplet 3/2 {g aes g} % trovare le tracce
  \tuplet 3/2 {ees f ees} \tuplet 3/2 {d ees c~} c8  r8 r4 r2 
  \break
  
  %----------
  
    \tuplet 3/2 { c8 d ees }  \tuplet 3/2 {d c d~} d g, r4 % da megara
    \tuplet 3/2 { c8 d ees }  \tuplet 3/2 {d c d~} d g  r4
    
  g8 g8 aes16 bes16 aes8 g8 r8 r4 |
  
  f8 g8 f16 ees16 |
   f8 d8    r4 r8
   
   
    \tuplet 3/2 { c8 d ees }  \tuplet 3/2 {d c d~} d g, r4 % affrontare
    \tuplet 3/2 { c8 d ees }  \tuplet 3/2 {d c d~} d g  r4
    
   g16 g8 aes8 g16 f8 g8 f16 ees8 f8 ees16 |
   d8 d8   ees4 r2
   c8 d ees f4 g8 g4~ 
   g4 r4 r2 \break
   
     ees16 ees8   d16 c16 d8  c16 bes c8   
   bes16 bes bes8 g16 |
   
   
    ees'8 f16 ees16 ees8 f16 ees16 ees8 f16 ees16 
   ees8 ees16 c16
   
   ees16 g8 aes16 g16 g8 aes16 g16 g8 aes16 g16 g8 ees16   
   
   f16 f8 g16 f16 f8 g16 f16 f8 g16 f16 f8 d16 
   r1|
    c8 d ees f4 g8 g4~ 
   g4 r4 r2 ||  \break
  
 
  
  

 
}
bassoGuida = \fixed c {
  \global
  \clef bass

 
  
}

% Accordi: una misura ciascuno (allineati alle 8 misure dell'arpeggio)
accordi = \chordmode {
  r1 
  c1:m  bes2 c2:m
  c1:m  bes2 c2:m
  f1:m 	c1:m
  bes1 aes1 
  aes2 c2:m
  c1:m c2:m bes4 c4:m
  c1:m c2:m bes4 c4:m
  ees1 bes1
  bes1 c1:m
  
  c1:m c1:m
  ees1 bes1
  
  c1:m c1:m
  ees1 bes1
  bes1 c1:m
 c1:m aes1
 ees1 bes:1
 ees1:m ees1:m
 c1:m
  
 
  
  %c2 f2 c2 a2:m c2 a2:m
  %d1:m f1 c2 a2:m f1
  %g1 c1 c2 a2:m f2 c2 c2 a2:m
  %f2 c2 c1 c1 e1:m a1:m a1:m f2 g2
  %a2:m g2 f2 c2 a2:m g2 f2 c2 c1 c2 d2:m
  %c2 f2 c1 c2 a2:m f1 g1 c1
}

arpeggioChitarra = \relative c' {
  \global
  % 8 misure (G, G, D/A, D, Em9, Em9, C9, G) – arpeggio a ottavi
  c,8 g' c d e2 | % C
  
}

\markup {
  \column {
    \bold "Accompagnamento chitarra"

    \small \italic "Partenza: malinconica e sospesa, con pennate leggere."
    \small \italic "Viaggio: movimento ternario e ondulatorio, come il mare."
    \small \italic "Navigazione: energica e incalzante, con accenti 3+3+2."
    \small \italic "Arrivo: ampio e luminoso, lasciando risuonare gli accordi."
    \vspace #0.5
  }
}

pennataPartenza = {
  \time 4/4
  c4\downbow->
  c8\downbow c8\upbow~
  c8 c8\upbow
  c8\downbow-> c8\upbow
}

pennataViaggio = {
  \time 4/4
  \repeat unfold 4 {
    \tuplet 3/2 {
      c4\downbow c8\upbow
    }
  }
}

pennataNavigazione = {
  \time 4/4
  c8\downbow-> c8\upbow c8\downbow
  c8\upbow-> c8\downbow c8\upbow
  c8\downbow-> c8\upbow
}

pennataArrivo = {
  \time 4/4
  c4\downbow->
  c8\downbow c8\upbow
  c4\downbow->
  c8\downbow c8\upbow
}

\score {
  \new RhythmicStaff {
    \override NoteHead.style = #'slash

    \mark \markup { \small \bold "Partenza" }
    \pennataPartenza
    \bar "||"

    \mark \markup { \small \bold "Viaggio" }
    \pennataViaggio
    \bar "||"

    \mark \markup { \small \bold "Navigazione" }
    \pennataNavigazione
    \bar "||"

    \mark \markup { \small \bold "Arrivo" }
    \pennataArrivo
    \bar "|."
  }

  \layout {
    indent = 0
    line-width = 150\mm
    ragged-right = ##t
  }
}





\score {
  <<
    
    \new ChordNames \with {
  midiInstrument = "acoustic grand"
  midiMinimumVolume = #0.0
  midiMaximumVolume = #0.0
} { \accordi }

    
    % --- Nomi degli accordi ---
   % \new ChordNames  {\set chordChanges = ##f  \accordi }

    % --- (facoltativo) Diagrammi chitarra allineati agli accordi ---
    % \new FretBoards { \accordi }

  
\new Staff \with {
  instrumentName = "Voce"
  midiInstrument = "piano"
  \override DynamicTextSpanner.staff-padding = #3
} <<
  \new Voice = "voce" {
    \dynamicUp
    \set Staff.midiMinimumVolume = #0.7
    \set Staff.midiMaximumVolume = #1.0
    \melodiaVoce
  }
>>

 % --- LYRICS legate alla Voice "voce" ---
    \new Lyrics \lyricsto "voce" { \testo }

%\new Staff \with {
%  instrumentName = "Basso"
%  shortInstrumentName = "Bs."
%  midiInstrument = "electric bass (pick)"} { \bassoGuida}

    % --- Staff VOCE ---
   % \new Staff <<
    %  \new Voice = "voce" {
    %    \mark \markup \box "Sospirata"

     %   \melodiaVoce
    %  }
   % >>

   

    % --- Staff CHITARRA (standard) con arpeggio ---
   % \new Staff \with {
   %   instrumentName = "Chitarra"
   %   midiInstrument = "acoustic guitar (nylon)"
   % } {
    % \clef "treble_8"
    %  \arpeggioChitarra
   % }

    % --- Tabulatura CHITARRA (stesso arpeggio) ---
    %\new TabStaff \with {
     % stringTunings = #guitar-tuning
    %} {
     % \arpeggioChitarra
    %}
  >>
  \layout { }
  \midi { \tempo 4 = 70 }
}
