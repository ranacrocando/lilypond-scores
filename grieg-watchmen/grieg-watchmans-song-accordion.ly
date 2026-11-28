\version "2.24.4"
#(set-default-paper-size "a4" 'portrait)
#(use-modules (lily accreg))
% this is based on
% https://imslp.org/wiki/Special:ReverseLookup/336077 (Edition Peters No. 1269, ed. Ruthardt; PDF pages 8-9, printed pages 6-7)
% licensed under the Creative Commons CC0 1.0 Universal Public Domain Dedication
% find the source code here: https://github.com/ranacrocando/lilypond-scores
%
% Accordion version of grieg-watchmans-song.ly (the piano original):
% the bass staff keeps only the lowest voice of the left hand; all other left-hand notes
% are moved to the upper staff (an octave higher where they would lie below F3,
% exact doublings merged). Exception: bars 7/15/23/51 keep both left-hand voices.
% Pedal marks are omitted; the pedalled Intermezzo bass notes are tied instead.
% Added for accordion: register suggestions (bars 0, 25, 40), portato in bars 3 and 47.
%
% Bar numbers follow the source: the upbeat is bar 0, the Intermezzo starts at bar 25,
% the return of the opening at bar 40.

\header {
  title = "Wächterlied"
  subtitle = "Watchman's Song"
  subsubtitle = "(Nach einer Aufführung von Shakespeare's Macbeth componirt)"
  instrument = "Accordion"
  composer = "Edvard Grieg (1843-1907)"
  opus = "Op. 12, No. 3"
  meter = \markup \italic "Source: Edition Peters No. 1269, ed. Ruthardt"
  tagline = \markup {
    \override #'(font-size . -4)
    \center-align {
      \column {
        \line {
          \bold "This work is dedicated to the public domain under the Creative Commons Zero (CC0) license."
        }
        \line {
          Based on
          \with-url
          #"https://imslp.org/wiki/Special:ReverseLookup/336077"
          "Edition Peters No. 1269 (Ruthardt)"
        }
      }
    }
  }
}

global = {
  \time 2/2
  \key e \major
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Shared phrases of the song (Molto Andante)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% bars 1-2 (= 13-14, 21-22, 45-46); the slur starts on the upbeat before
rhPhraseA = {
  e'4) e' dis' cis'8 b |
  <a cis' e'>2 <gis e'>4 r |
}
lhPhraseA = {
  e4) e dis cis8 b, |
  a,2 cis4 r |
}

% bar 7 and first half of bar 8 (= 15-16, 23-24)
% exception to the one-voice bass: bar 7 keeps the piano's two left-hand voices,
% so the E-D# suspension stays in the bass and the upper staff stays light
rhCadenceBar = {
  << { \voiceOne fis'4 fis' fis'4. e'8 }
     \new Voice { \voiceTwo cis'4 a <a b>2 } >> \oneVoice |
}
rhCadence = {
  \rhCadenceBar
  <gis b e'>2
}
lhCadenceBar = {
  << { \voiceOne e4 e e( dis) }
     \new Voice { \voiceTwo a,4 fis, b,2 } >> \oneVoice |
}
lhCadence = {
  \lhCadenceBar
  e,2
}

% bars 9-12 without the last beat (= 17-20, 41-44); bar 44 has no slur (tag noSlur)
rhPhraseB = {
  << {
    \voiceOne
    b'8 cis'' dis''4 dis'' b' |
    gis' ais' b' b'~ |
    b'8 cis'' dis'' b' dis''4 cis''8 b' |
    \tag #'slur { gis'4( ais' b') }
    \tag #'noSlur { gis'4 ais' b' }
  }
  \new Voice {
    \voiceTwo
    gis'4 fis' e'2~ |
    e'2 dis'4 r |
    gis'4 fis' e'2~ |
    e'2 dis'4
  } >> \oneVoice
}
lhPhraseB = {
  gis2 cis~ |
  cis4 fis b, r |
  gis2 cis~ |
  cis4 fis b,
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Intermezzo: four groups alternating between E minor and F major (Neapolitan)
% The septuplet arpeggios moved from the left hand to the upper staff, an octave higher.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

rhGhostsE = {
  r4 r8 \tuplet 7/4 { b32 e' g' b' g' e' b }
  r4 r8 \tuplet 7/4 { b32 e' g' b' g' e' b } |
  r2 r4 \tuplet 3/2 { <b e' g'>8 <e' g' b'> <g' b' e''>-> } |
  <g' b' e''>4. <e' g' b'>8 <b e' g'>4 <e' g' b'> |
  <d' fis' a' d''>1 |
}
lhGhostsE = {
  e,1~ |
  e,2. s4 |
  s1 |
  s1 |
}

% bars 29-31 (= 37-39)
rhGhostsF = {
  r4 r8 \tuplet 7/4 { c'32 f' a' c'' a' f' c' }
  r4 r8 \tuplet 7/4 { c'32 f' a' c'' a' f' c' } |
  r2 r4 \tuplet 3/2 { <c' f' a'>8 <f' a' c''> <a' c'' f''>-> } |
  <a' c'' f''>4. <f' a' c''>8 <c' f' a'>4 <e' a' c''> |
}
lhGhostsF = {
  f,1~ |
  f,2. s4 |
  s2. a4 |
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Right hand (treble side)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

rightHand = {
  \clef treble
  \global
  \tempo "Molto Andante e semplice."
  \discant "10"
  \partial 4 b4( |
  % bars 1-8
  \rhPhraseA
  <cis' e' fis'>4-_( <cis' e' fis'>-_ <b dis' fis'>-_ <b dis' fis'>-_) |
  <b e' gis'>2 r4 gis'4( |
  cis''4) cis'' b' a'8 gis' |
  << { \voiceOne a'2 gis' } \new Voice { \voiceTwo cis'4 dis' e'2 } >> \oneVoice |
  \rhCadence r4 b'4~ |
  % bars 9-16
  \removeWithTag #'noSlur \rhPhraseB b4( |
  \rhPhraseA
  \rhCadence r4 b'4~ |
  % bars 17-24
  \removeWithTag #'noSlur \rhPhraseB b4( |
  \rhPhraseA
  \rhCadence r2 |
  \bar "||"

  % bars 25-39: Intermezzo
  \key e \minor
  \tempo \markup \column { "Intermezzo." \normal-text "(Geister der Nacht.)" }
  \discant "11"
  \rhGhostsE
  \rhGhostsF
  <dis' fis'! b'>1 |
  \rhGhostsE
  \rhGhostsF
  \bar "||"

  % bars 40-52
  \key e \major
  \discant "10"
  <dis' fis' b'>2 r4 b'4~ |
  \removeWithTag #'slur \rhPhraseB b4( |
  \rhPhraseA
  <cis' e' fis'>4-_( <cis' e' fis'>-_ <cis' e' a'>-_ <cis' e' a'>-_) |
  <bis dis' gis'>2. gis'4( |
  cis''4) cis'' b' a'8 gis' |
  << { \voiceOne a'2 gis' } \new Voice { \voiceTwo cis'4 dis' e' bis } >> \oneVoice |
  << { \voiceOne fis'4^\markup \italic "ritard." fis' fis'4.( e'8) }
     \new Voice { \voiceTwo cis'4 a <a b>2 } >> \oneVoice |
  <gis b e'>1\fermata |
  \bar "|."
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Left hand (bass side): lowest voice only
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

leftHand = {
  \clef bass
  \global
  \partial 4 b,4( |
  % bars 1-8
  \lhPhraseA
  a,4-_( a,-_ b,-_ b,-_) |
  e,2 r4 gis4( |
  cis'4) cis' b a8 gis |
  a4 fis cis2 |
  \lhCadence r2 |
  % bars 9-16
  \lhPhraseB b,4( |
  \lhPhraseA
  \lhCadence r2 |
  % bars 17-24
  \lhPhraseB b,4( |
  \lhPhraseA
  \lhCadence r2 |

  % bars 25-39: Intermezzo
  \key e \minor
  \lhGhostsE
  \lhGhostsF
  b1 |
  \lhGhostsE
  \lhGhostsF

  % bars 40-52
  \key e \major
  b2 r |
  \lhPhraseB b,4( |
  \lhPhraseA
  a,4-_( a,-_ fis,-_ fis,-_) |
  gis,2. gis4( |
  cis'4) cis' b a8 gis |
  a4 fis cis gis, |
  \lhCadenceBar
  e,1\fermata |
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Dynamics (between the staves)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

dynamicsGhostsE = {
  s4. s8\pp s2 |
  s1 |
  s2.\< s4\! |
}

dynamics = {
  \partial 4 s4\p |
  s1*3 |
  s2. s4\mf |
  s1*20 |
  % Intermezzo
  \dynamicsGhostsE
  s1\f |
  s4. s8\pp s2 |
  s2. s4\< |
  s2.\> s4\! |
  s1 |
  \dynamicsGhostsE
  s1\f |
  s4. s8\pp s2 |
  s2. s4\< |
  s2.\> s4\! |
  % bars 40-52
  s2. s4\p |
  s2.\< s4\! |
  s2.\> s4\! |
  s2\< s4\> s4\! |
  s1*4 |
  s2.\< s4\! |
  s1*2 |
  s2 s4\> s8 s8\! |
  s1 |
}

\score {
  \new PianoStaff <<
    \new Staff = "rightHand" \rightHand
    \new Dynamics \dynamics
    \new Staff = "leftHand" \leftHand
  >>
  \layout {}
}
