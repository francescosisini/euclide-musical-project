\version "2.22.1"
\include "predefined-guitar-fretboards.ly"

\header {
  title = "AITEMATA"
  subtitle = "Euclide"
  composer = "Francesco Sisini"
  tagline = ##f
}

% Formato e staffsize gestiti da lilypond-book.
\paper {
  oddHeaderMarkup = \markup { }
  #(define fonts
    (set-global-fonts
      #:music "emmentaler"
      #:brace "emmentaler"
      #:factor (/ staff-height pt 23)))
}

global = { \key c \major \time 3/4 }

% --- TESTO SILLABATO ---
testo = \lyricmode {
  % Strofa 1
  Sei ri -- ma -- sto so -- lo tu e lo sai
  Un posto fra gli_altri non ce l’hai
  Tu non sei en -- tra -- to, tu non sei ser -- vi -- to
  Il quin -- to po -- stu -- la -- to va ban -- di -- to

  % Ritornello
  AI -- TE -- MA -- TA quat -- tro
  AI -- TE -- MA -- TA non mi ser -- ve
  AI -- TE -- MA -- TA un’ al -- tra
  AI -- TE -- MA -- TA

  % Strofa 2
  Ne_ho mo -- stra -- te già ven -- tot -- to
  riu -- sci -- rò sen -- za il tuo_aiu -- to
  do -- ve già so -- no riu -- sci -- to
  sen -- za ag -- giun -- gere una nuo -- va

  % Ritornello
  AI -- TE -- MA -- TA quat -- tro
  AI -- TE -- MA -- TA non mi ser -- ve
  AI -- TE -- MA -- TA un’ al -- tra
  AI -- TE -- MA -- TA

  % Bridge
  Se vo -- glio mo -- stra -- re su que -- sti qua -- der -- ni
  che so -- no con -- gru -- en -- ti gli_an -- go -- li inter -- ni
  al -- le Mu -- se mi do -- vrò pie -- ga -- re
  e da lo -- ro im -- plo -- ra -- re un’al -- tra
  
  % Ritornello
  AI -- TE -- MA -- TA quat -- tro
  AI -- TE -- MA -- TA non mi ser -- ve
  AI -- TE -- MA -- TA un’ al -- tra
  AI -- TE -- MA -- TA
}

% --- MELODIA PROVVISORIA ---
melodiaVoce = \relative g' {
  \global
  \tempo 4 = 70
  % Strofa 1
  \mark \markup \box "Strofa 1"
  c8 d8 e8 f8 e8 d8 |
  e8 r8 c8 a8  a8~a8   | \break
  c8 d8 e8 f8 e8 d8 |
  e4  r2 | \break
  f8 f16 f8 e8 d8. d8  |
  g8 g8 g8 f16 e8. e8 | \break
  c8 d16 d16 d8 d16 f8. e8 |
  c8 d8 c8. a8.  r8 | \break
  \bar "||"

  % Ritornello
  \mark \markup \box "Ritornello"
  e'8 e16 d8 e16 r8 a,8 a8 |
  e'4 e16 d8 e16 r4 | \break
  e8 e f e r4 |
  e4 e16 d8 e16 r4 |\break
  e8 f  e r8 r4 |
  e4 e16 d8 e16 r4 | \break
 
  
  \bar "||"

  % Strofa 2
  \mark \markup \box "Strofa 2"
  a,8 b8 c8 e8 d8 c8 |
  d8 e8 r8 r8 r8 r8 | 
  f8 e8 f8 e8 f8 e8 |
  d8. b8. r8 r4 | 
  c8 d8 f8 e8 d8 c8 |
  a8 a8 r8 r8 r8 r8 | 
  e8 f8 g8 a8 b8 c8 |
   d8 ees4 r8 r4 |
  \bar "||" \break

  % Ritornello
  \mark \markup \box "Ritornello"
  e8 e16 d8 e16 r8 a,8 a8 |
  e'4 e16 d8 e16 r4 | \break
  e8 e f e r4 |
  e4 e16 d8 e16 r4 |\break
  e8 f  e r8 r4 |
  e4 e16 d8 e16 r4 | \break
  \bar "||"

  % Bridge
  \mark \markup \box "Bridge"
  b16 f'8 e16 d c a8 r4 |
  b16 c8 d16 e d c8 r4 | 
  b16 f'8 e16 d c a16 a r4 |
  e16 f f8 e8 e8 r4 |
  g8 g8 r8 r8 r8 r8 | 
  g8 g8 g8 g8 g8 g8 |
  g8 g8 g8 g8 r8 r8 | 
  g8 g8 g8 g8 g8 g8 | \break
 
 
  \bar "||"
  
  
  % Ritornello
  \mark \markup \box "Ritornello"
  e8 e16 d8 e16 r8 a,8 a8 |
  e'4 e16 d8 e16 r4 | \break
  e8 e f e r4 |
  e4 e16 d8 e16 r4 |\break
  e8 f  e r8 r4 |
  e4 e16 d8 e16 r4 | \break
  g4. g8 g8 g8 |
  r2. | \break
  \bar "||"
}

% --- ACCORDI ---
accordi = \chordmode {
  % Strofa 1
  a2.:m |
  a2.:m |
  e2.:m |
  c2. |
  d2.:m |
  g2.:7 |
  d2.:m79 |
  a2.:m |

  % Ritornello
  a2.:m |
  c2. |
  c2. |
  a2.:m |
  c2.: |
  c2.: |
  
  % Strofa 2
  
  f2. |
  c2. |
  d2.:m |

  
  g2. |
  d2.:m |
  a2.:m |
  c2. |
  c2.:m |


  % Ritornello
  a2.:m |
  c2. |
  c2. |
  a2.:m |
  c2.: |
  c2.: |

  % Bridge
  f2.:maj7 |
  c2.:maj7 |
  f2.:maj7 |
  d2.:m7 |
  g2. |
  d2. |
  e2.:m |
  c2. |
  g2. |
}

% --- ACCOMPAGNAMENTO CHITARRA ---

\markup {
  \column {
    \bold "Accompagnamento chitarra"

    \small \italic "Strofa: andamento di valzer, leggero e ironico."
    \small \italic "Ritornello: incisivo e provocatorio, con accenti marcati."
    \small \italic "Bridge: sincopato e sospeso, lasciando risuonare gli accordi."
    \small \italic "Invocazione: movimento continuo con accenti 3+3."
    \vspace #0.5
  }
}

pennataStrofa = {
  \time 3/4
  c4\downbow->
  c8\downbow c8\upbow
  c8\downbow c8\upbow
}

pennataRitornello = {
  \time 3/4
  c8\downbow-> c8\upbow
  c4\downbow
  c4\downbow->-.
}

pennataBridge = {
  \time 3/4
  c4\downbow->
  c8\downbow c8\upbow~
  c8 c8\upbow
}

pennataInvocazione = {
  \time 3/4
  c8\downbow-> c8\upbow c8\downbow
  c8\upbow-> c8\downbow c8\upbow
}

\score {
  \new RhythmicStaff {
    \override NoteHead.style = #'slash

    \mark \markup { \small \bold "Strofa" }
    \pennataStrofa
    \bar "||"

    \mark \markup { \small \bold "Ritornello" }
    \pennataRitornello
    \bar "||"

    \mark \markup { \small \bold "Bridge" }
    \pennataBridge
    \bar "||"

    \mark \markup { \small \bold "Invocazione" }
    \pennataInvocazione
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
    \new ChordNames { \accordi }
    \new Staff \with {
      instrumentName = "Voce"
      midiInstrument = "flute"
    } <<
      \new Voice = "voce" { \melodiaVoce }
    >>
    \new Lyrics \lyricsto "voce" { \testo }
  >>
  \layout { }
  \midi { \tempo 4 = 70 }
}
