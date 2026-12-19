\version "2.24.4"
#(set-default-paper-size "a4" 'portrait)
#(set-global-staff-size 18)
#(use-modules (lily accreg))
% this is based on
% https://imslp.org/wiki/Special:ReverseLookup/336077 (Edition Peters No. 1269, ed. Ruthardt; PDF pages 8-9, printed pages 6-7)
% licensed under the Creative Commons CC0 1.0 Universal Public Domain Dedication
% find the source code here: https://github.com/ranacrocando/lilypond-scores
%
% Accordion version of grieg-watchmans-song.ly (the piano original):
% the bass staff keeps only the lowest voice of the left hand; all other left-hand notes
% are moved to the upper staff (an octave higher where they would lie below F3,
% exact doublings merged). Exception: bars 7/15/37 keep both left-hand voices.
% Pedal marks are omitted; the pedalled Intermezzo bass notes are tied instead.
% Added for accordion: register suggestions (bars 0, 18, 26), portato in bars 3 and 33.
% Bellows changes (open/close marks above the upper staff): see the variable `bellows`.
%
% Repeats as in the first edition (Copenhagen: Horneman, 1867, IMSLP #995554), which was
% used to cross-check; Peters writes them out. Bar numbers count written bars:
% upbeat = 0; bars 9-17 = Peters 9-24 (16 = 1st, 17 = 2nd ending);
% Intermezzo bars 18-25 = Peters 25-39 (25 = 1st ending); bar 26 = Peters 40 (2nd ending);
% bars 27-38 = Peters 41-52.

\header {
  title = "Vægtersang"
  instrument = "Accordion"
  composer = "Edvard Grieg (1843-1907)"
  arranger = "arr. ranacrocando"
  opus = "Op. 12, No. 3"
  meter = \markup \italic "Source: Edition Peters No. 1269, ed. Ruthardt"
  tagline = \markup {
    \override #'(font-size . -4)
    \center-align {
      \line {
        \bold "This work is dedicated to the public domain under the Creative Commons Zero (CC0) license."
        Based on
        \with-url
        #"https://imslp.org/wiki/Special:ReverseLookup/336077"
        "Edition Peters No. 1269 (Ruthardt)."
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

% bars 1-2 (= 13-14, 31-32); the slur starts on the upbeat before
rhPhraseA = {
  e'4) e' dis' cis'8 b |
  <a cis' e'>2 <gis e'>4 r |
}
lhPhraseA = {
  e4) e dis cis8 b, |
  a,2 cis4 r |
}

% bar 7 (= 15; bar 37 adds a slur and ritard.)
% exception to the one-voice bass: bar 7 keeps the piano's two left-hand voices,
% so the E-D# suspension stays in the bass and the upper staff stays light
rhCadenceBar = {
  << { \voiceOne fis'4 fis' fis'4. e'8 }
     \new Voice { \voiceTwo cis'4 a <a b>2 } >> \oneVoice |
}
lhCadenceBar = {
  << { \voiceOne e4 e e( dis) }
     \new Voice { \voiceTwo a,4 fis, b,2 } >> \oneVoice |
}

% bars 9-12 without the last beat (= 27-30); bar 30 has no slur (tag noSlur)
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
  r2 r4 \tuplet 3/2 { <b e' g'>8 <e' g' b'> <g' b' e''> } |
  <g' b' e''>4. <e' g' b'>8 <b e' g'>4 <e' g' b'> |
  <d' fis' a' d''>1 |
}
lhGhostsE = {
  e,1~ |
  e,2. s4 |
  s1 |
  s1 |
}

% bars 22-24
rhGhostsF = {
  r4 r8 \tuplet 7/4 { c'32 f' a' c'' a' f' c' }
  r4 r8 \tuplet 7/4 { c'32 f' a' c'' a' f' c' } |
  r2 r4 \tuplet 3/2 { <c' f' a'>8 <f' a' c''> <a' c'' f''> } |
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
  \discant "11"
  \partial 4 b4( |
  % bars 1-8
  \rhPhraseA
  <cis' e' fis'>4-_( <cis' e' fis'>-_ <b dis' fis'>-_ <b dis' fis'>-_) |
  <b e' gis'>2 r4 gis'4( |
  cis''4) cis'' b' a'8 gis' |
  << { \voiceOne a'2 gis' } \new Voice { \voiceTwo cis'4 dis' e'2 } >> \oneVoice |
  \rhCadenceBar
  <gis b e'>2 r4 b'4~ |
  % bars 9-17
  \repeat volta 2 {
    \removeWithTag #'noSlur \rhPhraseB b4( |
    \rhPhraseA
    \rhCadenceBar
  }
  \alternative {
    { <gis b e'>2 r4 b'4 | }
    { <gis b e'>2 r2 | }
  }

  % bars 18-26: Intermezzo
  \key e \minor
  \tempo \markup \column { "Intermezzo." \normal-text "(Geister der Nacht.)" }
  \discant "21"
  \repeat volta 2 {
    \rhGhostsE
    \rhGhostsF
  }
  \alternative {
    { <dis' fis'! b'>1 | }
    {
      \key e \major
      \discant "11"
      <dis' fis' b'>2 r4 b'4~ |
    }
  }

  % bars 27-38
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
  \lhCadenceBar
  e,2 r2 |
  % bars 9-17
  \repeat volta 2 {
    \lhPhraseB b,4( |
    \lhPhraseA
    \lhCadenceBar
  }
  \alternative {
    { e,2 r2 | }
    { e,2 r2 | }
  }

  % bars 18-26: Intermezzo
  \key e \minor
  \repeat volta 2 {
    \lhGhostsE
    \lhGhostsF
  }
  \alternative {
    { b1 | }
    {
      \key e \major
      b2 r |
    }
  }

  % bars 27-38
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

% also carries the system breaks (one page, breaks at phrase boundaries)
dynamics = {
  \partial 4 s4\p |
  s1*3 |
  s2. s4\mf |
  s1*2 | \break
  % bars 7-17
  s1*6 | \break
  s1*5 | \break
  % bars 18-25: Intermezzo
  s4. s8\pp s2 |
  s1 |
  s2.\< s4\! |
  s1\f | \break
  s4. s8\pp s2 |
  s2. s4\< |
  s2.\> s4\! |
  s1 |
  % bars 26-38
  s2. s4\p | \break
  s2.\< s4\! |
  s2.\> s4\! |
  s2\< s4\> s4\! |
  s1*3 | \break
  s1 |
  s2.\< s4\! |
  s1*2 |
  s2 s4\> s8 s8\! |
  s1 |
}


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Bellows changes (Balgwechsel), above the upper staff: one skip per written bar
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% open (Aufzug) and close (Zudruck)
bOpen = ^\markup \musicglyph "scripts.downbow"
bClose = ^\markup \musicglyph "scripts.upbow"

bellows = {
  \partial 4 s4\bOpen |
  % bars 1-8
  s1 | s1 | s1\bClose | s2. s4\bOpen |
  s1 | s1 | s1\bClose | s2. s4\bOpen |
  % bars 9-17
  s1 | s2. s4\bClose | s1 | s2. s4\bOpen |
  s1 | s1 | s1\bClose | s2. s4\bOpen | s1 |
  % bars 18-26: Intermezzo
  % open through the E minor group up to the D major chord (18-21),
  % close through the F major group up to the B major chord (22-25 and 26)
  s1\bOpen | s1 | s1 | s1 |
  s1\bClose | s1 | s1 | s1 | s2. s4\bOpen |
  % bars 27-38
  s1 | s2. s4\bClose | s1 | s2. s4\bOpen |
  s1 | s1 | s1\bClose | s2. s4\bOpen |
  s1 | s1 | s1\bClose | s1 |
}

\score {
  \new PianoStaff <<
    \new Staff = "rightHand" << \rightHand \new Voice \bellows >>
    \new Dynamics \dynamics
    \new Staff = "leftHand" \leftHand
  >>
  \layout {}
}
