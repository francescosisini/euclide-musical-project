\version "2.22.1"
\include "predefined-guitar-fretboards.ly"

\header {
  title = "Requiem"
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
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  #(define fonts
    (set-global-fonts
      #:music "emmentaler"
      #:brace "emmentaler"
      #:factor (/ staff-height pt 23)
    ))
}

global = { \key g \minor \time 4/4 }

% --- SEZIONI ---

testo = \lyricmode {
Og -- gi la -- scio ques -- ta ter -- ra
 e af -- fi -- do il mio lavo -- ro.
Se -- mi -- na -- to come un se -- me,
 na -- sce -- rà su un nuo -- vo suolo.
Le mie li -- nee, i miei seg -- menti,
 i miei cer -- chi, gli epi -- cen -- tri,
 na -- sce -- ranno anco -- ra a mag -- gio,
 ma sarà un nuo -- vo lin -- gu -- ag -- gio.
 
Sa -- ran -- no co -- di -- ci ci -- fra -- ti,
Nel -- la for -- ma inca -- psu -- lati
 E sa -- ran nuo -- ve ris -- pos -- te
 a doman -- de ora non po -- ste.
Quel -- lo che io non ho o -- sa -- to
 lo fa -- rà chi  ancor non na -- to,
 den -- tro la sua re -- li -- gio -- ne,
 su -- pe -- ran -- do l’e -- sau -- stio -- ne.
E con cal -- co -- lo essen -- zia -- le,
 senza usar ri -- ga e com -- pas -- so,
 par -- le -- rà de -- gli in -- fi -- ni -- ti
 sen -- za più sem -- bra -- re paz -- zo.
Qui si spe -- gne ad Ales -- san -- dria
 il mio fuo -- co del -- la vi -- ta,
 e sa -- ran -- no ora le mu -- se
 a de -- ci -- de -- re se_è ser -- vi -- ta.
La -- sce -- ran -- no un epi -- taf -- fio,
 un’  epi -- gra -- fe la mi -- a: 
 nel -- la ter -- ra gia -- ce_Eu -- cli -- de,
 che stu -- diò la geo -- me -- tria.
}
melodiaVoce = \relative g'' {
  \global
  %d4 a8 d4  a8 	d8 c |
  %bes4. g4. r4	|
  d4 d8 g4 d8  g8 f | % oggi lascio...
  ees4. c4. r4	| %  ... terra
  d4 d8 g4 d8  g8 f | % e affido...
  ees4. c4. r4	| % .. lavoro
 
  c16 d ees8 ees f g g  d r8| % seminato..
    d16 d ees 8 d c bes c8 a4|  % nascerà
   r8 a16 a d8 c bes16 a c8 bes8 r8 | %Le mie linee..
   bes16  bes bes8 bes 8 r8 c16 d16 d 8 d r8| % i miei cerchi
   d16 d d8 ees 8 f g g d4| % nasceranno ancoea...
  d16 d ees8 ees d c bes c a | % ma sarà...
  r8 d8 g bes d16 d c8 bes c16 c | %Saranno codici cifrati
  r 8 d,16 d c'8 bes a g f4| %Nella forma incapsulati
  r8 f16 g16 bes8 c d d16 d8. a8| %e saran nuove risposte
  r8 a16 bes bes8 bes c d8. d8. | % a domande ora non poste
  r8 g,8 f16 ees d8  a8 d8 a8 c16 c16| % quello che io non ho osato
  %bes r4 r2 |
  r8 bes c16 d ees8 f g g ges8| % lo farà chi 
  r8 d16 ees g8  f16 ees d8 f8 ees4 | % dentro la sua religione
  r8 ees16 g bes8 bes  a8 g8 bes  a | % superando l'esaustion
  r8 g16 g g8 g  a8  bes8 bes g8  | % e con calcolo essenziale
  r8 g16 g g8 g  a8  bes8 bes g8  | % senza usare riga..
  r8 g16 g g8 g  a8  bes8 bes bes8  | % parlerà
  bes a g a8.r8 a8 a a  |a8. a4  r2
  d,8 g bes bes a g bes bes |
  a8 g16 a8 g ges g a a r16 |
  ees f16 g8 g g a bes  f8. r16
  f16 g8 bes f ees ees d d d|
  g16 a16 bes8 a8. g16 a16 bes 8 g8. r16|
  bes,16 g'8 bes16 a8 g a bes4 r8 |
  
  g16 a16 bes16 bes8 r8 a g bes 16 bes 8 r8|
  bes8 bes a4 r4 d,|
  bes' a g2
  

}
bassoGuida = \fixed c {
  \global
  \clef bass

 
  
}

% Accordi: una misura ciascuno (allineati alle 8 misure dell'arpeggio)
accordi = \chordmode {
  g1:m d1:7  g1:m d1:7
  c2:m g2:m d1:7 
  d2:7 ees2 ees2 bes2
  bes2 d2:7 d1:7
  g2:m c2:m f2 bes2
  g2:m d2:7 d1:7
  g2:m d2:7
  %d1:7 
  g2:m d2:7
  c1:m g1:m
  ees1 g1:m
  ees1 d1:7
  d1:7
  g1:m d1:7
  c1:m bes1:m
  c1:m g1:m
  d1:7 d1:7
  g1:m
 
  
 
  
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
  c,8 g' c d e2 | % C
  b,8 e b ' d e 2 | %Em
  c,8 g' c d e2 | % C
  a,,8 e' a c e2 | % Am
  g,,8 e' a c e2 | % Am/G
  b,8 g b c' b2 | % G
  <c, e g c>2 <d a' f' >2   | % c - Dm
  <c e g c>2 <e a c >2   | % c - F
  <c e g c>2 <e a c >2   | % c - am
  <c e g c>2 <e a c >2   | % c - am
  <d' a f c>1   | % Dm
  <c a f c>1   | % Dm
  <c, e g c>2 <a e' c' >2   | % c - Am
  <f' a c >1   | % F
  <e g  b>1 | % G
  %<c e g c>2 <c e g c>2   | % c 
  <c e g c>2 <c e g c>2   | % c 
  <c e g c>2 <e a c >2   | % c - am
  <e a c >2  <c e g c>2   | % F - C
  <c e g c>2 <e a c >2   | % c - am
  <e a c >2  <c e g c>2   | % F - C
  <c e g c>2 <c e g c>2   | % c 
  <b e g >2 <b e g>2   | % Em
  <e a c >1   | %  am
  <e a c >1   | %  am
  <f a c >2  <b d g >2   | % F - G
  <e, a c >2 <b e g >2   | % c - am
  <f' a c >2  <c e g c>2   | % F - C
  <e a c >2 <b e g >2   | % c - am
  <f' a c >2  <c e g c>2   | % F - C
  <c e g c>2 <e g b>2   | % c - Em
  <c e g c>2 <e a c >2   | % c - F
  <c e g c>2 <e a c >2   | % c - F
  <c e g c>2 <c e g c>2   | % c 
  <e, a c >2 <b e g >2   | % c - am
  <f' a c >1   | % F 
  <b d g >1   | %  G
  <c e g c>1  | % c 

}

% --- ACCOMPAGNAMENTO CHITARRA ---

\markup {
  \column {
    \bold "Accompagnamento chitarra"

    \small \italic "Congedo: intimo e sospeso, con bassi profondi e risonanti."
    \small \italic "Semina: regolare e delicato, senza interrompere il canto."
    \small \italic "Visione: fluido e luminoso, con movimento sincopato."
    \small \italic "Superamento: crescendo con accenti 3+3+2."
    \small \italic "Epitaffio: solenne, riducendo progressivamente il movimento."
    \small \italic "Finale: lasciare estinguere naturalmente il suono."
    \vspace #0.5
  }
}

pennataCongedo = {
  \time 4/4
  c4.\downbow->
  c8\upbow
  c4.\downbow->
  c8\upbow
}

pennataSemina = {
  \time 4/4
  c4\downbow->
  c8\downbow c8\upbow
  c4\downbow->
  c8\downbow c8\upbow
}

pennataVisione = {
  \time 4/4
  c4\downbow->
  c8\downbow c8\upbow~
  c8 c8\upbow
  c8\downbow-> c8\upbow
}

pennataSuperamento = {
  \time 4/4
  c8\downbow-> c8\upbow c8\downbow
  c8\upbow-> c8\downbow c8\upbow
  c8\downbow-> c8\upbow
}

pennataEpitaffio = {
  \time 4/4
  c2\downbow->
  c2\downbow
}

pennataFinale = {
  \time 4/4
  c1\downbow\fermata
}

\score {
  \new RhythmicStaff {
    \override NoteHead.style = #'slash

    \mark \markup { \small \bold "Congedo" }
    \pennataCongedo
    \bar "||"

    \mark \markup { \small \bold "Semina" }
    \pennataSemina
    \bar "||"

    \mark \markup { \small \bold "Visione" }
    \pennataVisione
    \bar "||"

    \break

    \mark \markup { \small \bold "Superamento" }
    \pennataSuperamento
    \bar "||"

    \mark \markup { \small \bold "Epitaffio" }
    \pennataEpitaffio
    \bar "||"

    \mark \markup { \small \bold "Finale" }
    \pennataFinale
    \bar "|."
  }

  \layout {
    indent = 0
    line-width = 150\mm
    ragged-right = ##t
  }
}

\pageBreak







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
  midiInstrument = "voice oohs"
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
  \midi { \tempo 4 = 90 }
}
