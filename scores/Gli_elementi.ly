\version "2.22.1"
\header {
  title = "Gli elementi"
  subtitle = "Euclide"
  composer = "Francesco Sisini"
  tagline = ##f
}
#(set-global-staff-size 18)
\paper {
  #(set-paper-size "a4")
  ragged-last-bottom = ##f
}
global = { \key c \minor \time 4/4 }

% Il trattino separa le sillabe, _ unisce le vocali sullo stesso attacco.
testo = \lyricmode {
  % Ritornello
  Dal -- le pre -- mes -- se scen -- de a
  ter -- ra_il sa -- pe -- re
  co -- me vo -- le -- va -- si
  di -- mo -- stra -- re!
  % Strofa 1
  Io non pre -- ten -- do
  di_a -- ver ra -- gio -- ne,
  chie -- do sol -- tan -- to
  per con -- ces -- sio -- ne
  si trac -- ci_u -- na li -- ne -- a
  tra due pun -- ti da -- ti,
  e per con -- ces -- sio -- ne,
  sia -- no_es -- si_al -- lon -- ta -- na -- ti.
  % Strofa 2
  Se_a -- des -- so_ac -- cet -- ti
  che_io lo possa fa -- re,
  e con la stessa gra -- zia
  tu_mi vorrai_i -- mita -- re,
  non im -- por -- ta_al -- lo -- ra
  ca -- pi -- re l’in -- fi -- ni -- to,
  sa -- rà nel lin -- guag -- gio
  es -- so de -- fi -- ni -- to.
  % Platone · Timeo 52a–b
  TRÌ -- ton dè
  GÉ -- nos es -- TÌ
  e dè
  KÒ -- ra
  PÀ -- sis ge -- NÉ -- se -- os
  de -- xa -- MÉni
  au -- TÌ dè
  À -- mor -- fos
  % Bridge
  Quel  che_ho co -- stru -- i -- to
  so -- no anel -- li e_son ca -- te -- ne
  che_u -- ni -- sco -- no sa -- pe -- ri,
  li fan -- no sta -- re_in -- sie -- me.
  % Euclide
  % Euclide · Elementi, Libro I, Nozione comune 1
  Ta to au -- TÒ
  Ì -- sa kai al -- LÌ -- lois
  es -- TÌN Ì -- sa
  % Ritornello
   Dal -- le pre -- mes -- se scen -- de a
  ter -- ra_il sa -- pe -- re
  co -- me vo -- le -- va -- si
  di -- mo -- stra -- re!
  % Strofa 3
   C’è sol -- tan -- to_un
   ri -- schio,
  un ma -- le
  da e -- vi -- ta -- re:
  se_il pri -- mo toc -- ca
  l’ul -- ti -- mo,
  u -- nen -- do -- si
  in col -- la -- re.
  % Ritornello finale
 Dal -- le pre -- mes -- se scen -- de a
  ter -- ra_il sa -- pe -- re
  co -- me vo -- le -- va -- si
  di -- mo -- stra -- re!
}

melodiaVoce = \relative c' {
  \global
  \tempo 4 = 84
  \barNumberCheck #1
  %\mark \markup \bold "Ritornello"
   g'8 ees'16 d c8 bes16~aes16 aes4 ees'4|
  c8 c d16 ees d8 c4 r4|
  d8 ees16 f16 ees8 d8 bes4 r4 |
  g'8 aes8 g4 g4 r4 \bar "||" \break
  % Levare autonomo dopo le quattro battute complete del ritornello.
  \set Timing.measureLength = #(ly:make-moment 3/16)
  c,16 c16 d16 |
  \set Timing.measureLength = #(ly:make-moment 1/1)
  \set Score.currentBarNumber = #5
  \barNumberCheck #5
  % Io non pre- | ten-do di_a-ver ra-gio-ne
  % Chie-do sol- riprende il levare una terza diatonica sotto.
  ees8 ees16 ees16 ees8 d16 d16 c16~ c8 r8 ees16 ees16 ees16 |
  % tan-to per con-ces-sio-ne
  ees8 ees16 ees16 f8 f16 g8 ees8 r8 ees16 ees16 f16 |
  % Mi bemolle: na li-ne-a tra due pun-ti da-ti
  g16 g16 g16 g16 f16 f16 g16 f16 ees8 ees8 r16 bes16 bes16 c16 |
  % Si bemolle: ces-sio-ne sia-no_es-si_al-lon-ta-na-ti
  d16 d16 d16 d16 c16 c16 d16 c16 bes8 bes8 r16 c16 c16 d16 \bar "||" \break

  \barNumberCheck #9
  % Strofa 2. "Se_a-des-so_ac-" sul levare della battuta precedente.
  % cet-ti che_io lo pos-sa fa-re
   ees8 ees16 ees16 ees8 d16 d16 c16~ c8 r8 ees16 ees16 ees16 |

  % stes-sa gra-zia tu mi vor-rai_i-mi-ta-re
 ees8 ees16 ees16 f8 f16 g8 ees8 r8 ees16 ees16 f16 |
  % ta_al-lo-ra ca-pi-re l’in-fi-ni-to
  bes,8 ees16 ees16 ees8 d16 d16 c8 d16 ees8 bes8. |
   r16 bes16 bes16 bes16 
  % lin-guag-gio es-so de-fi-ni-to
 d16 d16 d16 bes16 c16 c16 bes16 c16 bes8~bes8 \bar "||" \break
 
  
  %\pageBreak
  \barNumberCheck #17
  \mark \markup \bold "Platone · Timeo 52a–b"
  c8 c4 r8 bes8 c8 c8 r8 |
  c8 c c r8 aes8 aes aes r8 |
  g8 g g r8 g8 bes g r8  |
  bes8 aes8 bes8 r8 bes8 f8 bes8 r8 | %\break
  c8 c c r8 r2 |
  \bar "||" \break
  \barNumberCheck #25
  %\mark \markup \bold "Bridge"
  c8 d8 ees8 g8 f8. f8. r8 |
  ees16 f g8 f8 ees8 d8 d8. d8. |
  g8 bes8. aes16 aes8 g8. f8 f8.   |
  g8 g8 g8 g8 g8 g8 g4 \bar "||" \break
  \barNumberCheck #29
  \mark \markup \bold "Euclide · Elementi I, Nozione comune 1"
  bes,8 ees f g4 f8 ees r8 |
  ees8 f8 g f4 f8 f8 r8 |
  f8~8~g4 f~f | \bar "||" \break
  \barNumberCheck #33
  %\mark \markup \bold "Ritornello"
   g,8 ees'16 d c8 bes16~aes16 aes4 ees'4|
  c8 c d16 ees d8 c4 r4|
  d8 ees16 f16 ees8 d8 bes4 r4 |
  g'8 aes8 g4 g4 r4 \bar "||" \break
  \barNumberCheck #37
  %\mark \markup \bold "Strofa 3"
  c,8 d8 ees8 g8 f8. f8. r8 |
  ees16 f g8 f8 ees8 d8 d8. d8. |
  g8 bes8. aes16 aes8 g8 f8 f8 f8   |
  g16 g8 g8 g8 g8 g8. g8 g8 | \bar "||" \break

  \barNumberCheck #45
  %\mark \markup \bold "Ritornello"
   g,8 ees'16 d c8 bes16~aes16 aes4 ees'4|
  c8 c d16 ees d8 c4 r4|
  d8 ees16 f16 ees8 d8 bes4 r4 |
  g'8 aes8 g4 g4 r4 
  \fermata \bar "|."
  \barNumberCheck #49
}

accordi = \chordmode {
  % Ritornello
  ees1 | aes1 | bes1 | ees1 |
  % Strofa 1
  s16*3
  c1:m | aes1 | ees1 | bes1 |
  % Strofa 2
  c1:m | aes1 | ees1 | bes1 |
  c1:m | aes1 | ees1 | bes1 |
  % Platone · Timeo 52a–b
  bes1 | ees1 | c1:m | bes1 |
  c1:m | 
  % Bridge
  ees1 | bes1 | bes2 ees2 | 
  % Euclide
  ees1 | aes1 | bes1 | ees1 |
  % Ritornello
  bes1 | ees1 | c1:m | bes1 |

 
  % Ritornello finale
 ees1 | aes1 | bes1 | ees1 |
  \barNumberCheck #49
}

% --- ACCOMPAGNAMENTO CHITARRA ---

\markup {
  \column {
    \bold "Accompagnamento chitarra"

    \small \italic "Ritornello: aperto, luminoso e celebrativo."
    \small \italic "Strofa: regolare e cadenzata, privilegiando le corde basse."
    \small \italic "Greco: solenne e misurato, lasciando risuonare gli accordi."
    \small \italic "Bridge: movimento continuo con accenti 3+3+2."
    \vspace #0.5
  }
}

pennataRitornello = {
  \time 4/4
  c4\downbow->
  c8\downbow c8\upbow~
  c8 c8\upbow
  c8\downbow-> c8\upbow
}

pennataStrofa = {
  \time 4/4
  c4\downbow->
  c8\downbow c8\upbow
  c4\downbow->
  c8\downbow c8\upbow
}

pennataGreco = {
  \time 4/4
  c4\downbow->
  c4\downbow
  c4\downbow->
  c4\downbow
}

pennataBridge = {
  \time 4/4
  c8\downbow-> c8\upbow c8\downbow
  c8\upbow-> c8\downbow c8\upbow
  c8\downbow-> c8\upbow
}

\score {
  \new RhythmicStaff {
    \override NoteHead.style = #'slash

    \mark \markup { \small \bold "Ritornello" }
    \pennataRitornello
    \bar "||"

    \mark \markup { \small \bold "Strofa" }
    \pennataStrofa
    \bar "||"

    \mark \markup { \small \bold "Greco" }
    \pennataGreco
    \bar "||"

    \mark \markup { \small \bold "Bridge" }
    \pennataBridge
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
    } {
      \set chordChanges = ##f
      \accordi
    }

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

    \new Lyrics \lyricsto "voce" {
      \testo
    }
  >>

  \layout { }
  \midi { \tempo 4 = 84 }
}