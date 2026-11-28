\version "2.24.4"
#(set-default-paper-size "a4" 'portrait)
#(set-global-staff-size 17)
% this is based on
% https://imslp.org/wiki/Special:ReverseLookup/336077 (Edition Peters No. 1269, ed. Ruthardt; PDF pages 8-9, printed pages 6-7)
% licensed under the Creative Commons CC0 1.0 Universal Public Domain Dedication
% find the source code here: https://github.com/ranacrocando/lilypond-scores
%
% Repeats as in the first edition (Copenhagen: Horneman, 1867, IMSLP #995554), which was
% used to cross-check; Peters writes them out. Bar numbers count written bars:
% upbeat = 0; bars 9-17 = Peters 9-24 (16 = 1st, 17 = 2nd ending);
% Intermezzo bars 18-25 = Peters 25-39 (25 = 1st ending); bar 26 = Peters 40 (2nd ending);
% bars 27-38 = Peters 41-52.

\header {
  title = "Wächterlied"
  subtitle = "Watchman's Song"
  subsubtitle = "(Nach einer Aufführung von Shakespeare's Macbeth componirt)"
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

% bars 1-2 (= 13-14, 31-32); the slur starts on the upbeat before
rhPhraseA = {
  e'4) e' dis' cis'8 b |
  <a cis'>2 <gis e'>4 r |
}
lhPhraseA = {
  e4) e dis cis8 b, |
  <a, e>2 <cis e>4 r |
}

% bar 7 (= 15; bar 37 adds a slur and ritard.)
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
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

rhGhostsE = {
  s1 |
  r2 r4 \tuplet 3/2 { <b e' g'>8 <e' g' b'> <g' b' e''>-> } |
  <g' b' e''>4. <e' g' b'>8 <b e' g'>4 <e' g' b'> |
  <d' fis' a' d''>1 |
}
lhGhostsE = {
  << {
    \voiceOne
    r4\sustainOn r8 \tuplet 7/4 { b,32 e g b g e b, }
    r4 r8 \tuplet 7/4 { b,32 e g b g e b, }
  }
  \new Voice { \voiceTwo e,2 e, } >> \oneVoice |
  e,2.\sustainOff s4 |
  s1 |
  s1 |
}

% bars 22-24
rhGhostsF = {
  s1 |
  r2 r4 \tuplet 3/2 { <c' f' a'>8 <f' a' c''> <a' c'' f''>-> } |
  <a' c'' f''>4. <f' a' c''>8 <c' f' a'>4 <e' a' c''> |
}
lhGhostsF = {
  << {
    \voiceOne
    r4\sustainOn r8 \tuplet 7/4 { c32 f a c' a f c }
    r4 r8 \tuplet 7/4 { c32 f a c' a f c }
  }
  \new Voice { \voiceTwo f,2 f, } >> \oneVoice |
  f,2.\sustainOff s4 |
  s2. a4 |
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Right hand
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

rightHand = {
  \clef treble
  \global
  \tempo "Molto Andante e semplice."
  \partial 4 b4( |
  % bars 1-8
  \rhPhraseA
  <cis' fis'>4-.( <cis' fis'>-. <b fis'>-. <b fis'>-.) |
  <b gis'>2 r4 gis'4( |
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
  \repeat volta 2 {
    \rhGhostsE
    \rhGhostsF
  }
  \alternative {
    { <dis' fis'! b'>1 | }
    {
      \key e \major
      <dis' fis' b'>2 r4 b'4~ |
    }
  }

  % bars 27-38
  \removeWithTag #'slur \rhPhraseB b4( |
  \rhPhraseA
  <cis' fis'>4-.( <cis' fis'>-. <cis' a'>-. <cis' a'>-.) |
  <bis gis'>2. gis'4( |
  cis''4) cis'' b' a'8 gis' |
  << { \voiceOne a'2 gis' } \new Voice { \voiceTwo cis'4 dis' e' bis } >> \oneVoice |
  << { \voiceOne fis'4^\markup \italic "ritard." fis' fis'4.( e'8) }
     \new Voice { \voiceTwo cis'4 a <a b>2 } >> \oneVoice |
  <gis b e'>1\fermata |
  \bar "|."
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Left hand
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

leftHand = {
  \clef bass
  \global
  \partial 4 b,4( |
  % bars 1-8
  \lhPhraseA
  <a, e>4-.( <a, e>-. <b, dis>-. <b, dis>-.) |
  <e, e>2 r4 gis4( |
  cis'4) cis' b a8 gis |
  a4 fis cis2 |
  \lhCadenceBar
  <e, b, e>2 r2 |
  % bars 9-17
  \repeat volta 2 {
    \lhPhraseB b,4( |
    \lhPhraseA
    \lhCadenceBar
  }
  \alternative {
    { <e, b, e>2 r2 | }
    { <e, b, e>2 r2 | }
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
  <a, e>4-.( <a, e>-. <fis, e>-. <fis, e>-.) |
  <gis, dis>2. gis4( |
  cis'4) cis' b a8 gis |
  a4 fis cis gis, |
  << { \voiceOne e4 e e( dis) }
     \new Voice { \voiceTwo a,4 fis, b,2 } >> \oneVoice |
  <e, b, e>1\fermata |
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

\score {
  \new PianoStaff <<
    \new Staff = "rightHand" \rightHand
    \new Dynamics \dynamics
    \new Staff = "leftHand" \leftHand
  >>
  \layout {}
}
