\version "2.24.4"
#(set-default-paper-size "a4" 'portrait)
#(set-global-staff-size 18)
% this is based on
% https://imslp.org/wiki/Special:ReverseLookup/12599 (London: Novello & Co., Plate 3533)
% licensed under the Creative Commons CC0 1.0 Universal Public Domain Dedication
% find the source code here: https://github.com/ranacrocando/lilypond-scores
%
% Bar numbers count written bars.
% Structure of the Marche Pontificale:
%   bars  1-8    main theme
%   bars  9-16   its repeat
%   bars 17-24   intermezzo 1
%   bars 25-32   second main theme
%   bars 33-57   second interlude
%   bars 58-65   third main theme
%   bars 66-77   third interlude
%   bars 78-141  Trio in B-flat (variables upperEnd, lowerEndOne, lowerEndTwo, pedalEnd)

\header {
  title = "Marche Pontificale"
  composer = "Jacques-Nicolas Lemmens (1823-1881)"
  subtitle = "Trois Sonates pour Orgue"
  piece = "2nd Movement from 'Sonata Pontificale'"
  meter = \markup \italic "Source: London: Novello & Co., Plate 3533"
  tagline = \markup {
    \override #'(font-size . -4)
    \center-align {
      \line {
        \bold "This work is dedicated to the public domain under the Creative Commons Zero (CC0) license."
        Based on
        \with-url
        #"https://imslp.org/wiki/Special:ReverseLookup/12599"
        "London: Novello & Co., Plate 3533."
      }
    }
  }
}

global = {
  \key d \major
  \time 4/4
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Upper staff, bars 1-77
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

upperStart = {
  \clef treble
  \global
  \tempo 4 = 108

  % ---- main theme (bars 1-8) ----
  % 1
  <fis' a' d''>2\f <a' d'' fis''>8.-. d''16-. fis''8-. a''8-. |
  % 2
  <d''~ fis''~ d'''>2 <d'' fis'' cis'''>2 |
  % 3-4
  <<
    {
      \voiceOne
      b''2( a''4)-. \tuplet 3/2 { fis''8-. g''8-. a''8-. } |
      g''4-. fis''4-. e''2 |
    }
    \new Voice {
      \voiceTwo
      <b' d''~ g'' b''>2 <a'~ d''>2 |
      <a' cis''>4 <a' d''>4 <a' cis''>2 |
    }
  >>
  \oneVoice
  % 5
  <fis' ais' cis'' e'' fis''>2( <g' b' d'' g''>8.-.) <fis' fis''>16-. <g' g''>8-. <gis' gis''>8-. |
  % 6
  <a' cis'' e'' g'' a''>2( <b' d'' fis'' b''>8.-.) <a' a''>16-. <b' b''>8-. <bis' bis''>8-. |
  % 7
  <cis'' eis'' gis'' b'' cis'''~>2 <e'' fis'' ais'' cis''' e'''>4-. <d'' fis'' b'' d'''>8-. <cis'' e'' a'' cis'''>8-. |
  % 8
  <b' d'' gis'' b''>4. <a' cis'' e'' a''>8 <a' cis'' e'' a''>4 r4 |

  % ---- main theme, repeat (bars 9-16) ----
  % 9
  <fis' a' d''>2 <a' fis''>8.-. d''16-. fis''8-. a''8-. |
  % 10-15
  <<
    {
      \voiceOne
      <d'' d'''>2 <cis'' cis'''>2 |
      <b' b''>2 << a'2 { a''4 \tuplet 3/2 { fis''8-. g''8-. a''8-. } } >> |
      g''4-. fis''4-. e''2-. |
      cis''4( e''4 <g' b' d'' g''>8.-.) fis''16-. g''8-. gis''8-. |
      e''4( g''4 <b' d'' fis'' b''>8.) a''16 b''8 bis''8 |
      gis''4( b''4 <d'' fis'' a'' d'''>4-.)
    }
    \new Voice {
      \voiceTwo
      fis''4 g''2 fis''4 |
      d''4 e''2 d''4 |
      <a' cis''>4 <a' d''>4 <a' cis''>2 |
      <fis' ais' cis'' fis''>2 s2 |
      <a' cis'' e'' a''>2 s2 |
      <cis'' eis'' gis'' cis'''>2 s4
    }
  >>
  \oneVoice
  <b' d'' g''>8-. <a' d'' fis''>8-. |
  % 16
  <g' a' cis'' e''>4. <fis' a' d''>8 q4 r4 | \bar ".."

  % ---- intermezzo 1 (bars 17-24) ----
  % 17-18
  fis'2 d'4 \tuplet 3/2 { e'8-.( fis'8-. g'8-.) } |
  a'4 g'8 fis'8 e'2 |
  % 19-24
  <<
    {
      \voiceOne
      r4 fis'8. fis'16 b'2 |
      a'2 g'2 |
      fis'2 d'4 \tuplet 3/2 { e'8( fis'8 g'8) } |
      a'4 g'8 fis'8 e'2 |
      r4 cis''2 b'4~ |
      b'8 a'4 gis'8 fis'4 r4 |
    }
    \new Voice {
      \voiceTwo
      d'2. g'4~ |
      g'4 fis'2 \tuplet 3/2 { e'8( d'8 cis'8) } |
      c'2 b2 |
      a4 b4 cis'4 cis'8. cis'16 |
      fis'4 e'4 d'2 |
      cis'4 b4 a4 r4 |
    }
  >>
  \oneVoice
  \bar ".."

  % ---- second main theme (bars 25-32) ----
  % 25
  <fis' a' d''>2 <a' fis''>8.-. d''16-. fis''8-. a''8-. |
  % 26-31
  <<
    {
      \voiceOne
      <d'' d'''>2( <cis'' cis'''>2) |
      <b' b''>2( << a'2 { a''4) \tuplet 3/2 { fis''8-. g''8-. a''8-. } } >> |
      g''4-. fis''4-. e''2-. |
      cis''4( e''4 <g' b' d'' g''>8.-.) fis''16-. g''8-. gis''8-. |
      e''4( g''4 <b' d'' fis'' b''>8.-.) a''16-. b''8-. bis''8-. |
      gis''4( b''4 <d'' fis'' a'' d'''>4)
    }
    \new Voice {
      \voiceTwo
      fis''4 g''2 fis''4 |
      d''4 e''2 d''4 |
      <a' cis''>4 <a' d''>4 <a' cis''>2 |
      <fis' ais' cis'' fis''>2 s2 |
      <a' cis'' e'' a''>2 s2 |
      <cis'' eis'' gis'' cis'''>2 s4
    }
  >>
  \oneVoice
  <b' d'' g''>8-. <a' d'' fis''>8-. |
  % 32
  <g' a' cis'' e''>4. <fis' a' d''>8 q4 r4 | \bar ".."

  % ---- second interlude (bars 33-57) ----
  <<
    {
      \voiceOne
      % 33
      b'2( \tuplet 3/2 { cis''8-!) d''8-! e''8-! } \tuplet 3/2 { d''4-! cis''8-! } |
      % 34
      b'2( \tuplet 3/2 { cis''8-!) d''8-! e''8-! } \tuplet 3/2 { d''4-! cis''8( } |
      % 35
      \tuplet 3/2 { b'4 cis''8 } \tuplet 3/2 { d''4 e''8 } \tuplet 3/2 { fis''4 e''8 } \tuplet 3/2 { a''4 g''8 } |
      % 36
      \tuplet 3/2 { fis''4 a''8 } \tuplet 3/2 { b''4 e''8 } \tuplet 3/2 { fis''4 cis''8) } \tuplet 3/2 { \acciaccatura { e''8 } d''4-! cis''8-! } |
      % 37
      b'2( \tuplet 3/2 { cis''8-!) d''8-! e''8-! } \tuplet 3/2 { d''4 cis''8 } |
      % 38
      b'2 \tuplet 3/2 { gis'8-! a'8-! b'8-! } \tuplet 3/2 { a'4-! gis'8( } |
      % 39
      \tuplet 3/2 { cis''4 a'8 } \tuplet 3/2 { fis'4 gis'8 } \tuplet 3/2 { a'4 b'8 } \tuplet 3/2 { gis'4 d''8 } |
      % 40
      \tuplet 3/2 { cis''4 a'8 } \tuplet 3/2 { fis'4 gis'8 } \tuplet 3/2 { a'4 b'8 } \tuplet 3/2 { gis'4 a'8 } |
      % 41
      g'1)~ |
      % 42
      g'8. fis'16 g'8. fis'16 g'8. g'16 b'8. a'16 |
      % 43
      \tuplet 3/2 { g'4 e'8 } \tuplet 3/2 { c'4 g8 } \tuplet 3/2 { e4 g8 } \tuplet 3/2 { c'8 e'8 g'8 } |
      % 44
      \tuplet 3/2 { c''4 g'8 } \tuplet 3/2 { e''4 c''8 } \tuplet 3/2 { g''4 e''8 } \tuplet 3/2 { d''8 e''8 a'8 } |
      % 45
      b'2( \tuplet 3/2 { cis''8-!) d''8-! e''8-! } \tuplet 3/2 { d''4-! cis''8-! } |
      % 46
      b'2( \tuplet 3/2 { cis''8-!) e''8-! d''8-! } \tuplet 3/2 { cis''4-! d''8-!( } |
      % 47
      \tuplet 3/2 { b'4 cis''8 } \tuplet 3/2 { d''4 e''8 } \tuplet 3/2 { fis''4 e''8 } \tuplet 3/2 { a''4 g''8 } |
      % 48
      \tuplet 3/2 { fis''4 a''8 } \tuplet 3/2 { b''4 e''8 } \tuplet 3/2 { fis''4 cis''8) } \tuplet 3/2 { \acciaccatura { e''8 } d''4-! cis''8-! } |
      % 49
      b'2 \tuplet 3/2 { cis''8-! d''8-! e''8-! } \tuplet 3/2 { d''4-! cis''8-! } |
      % 50
      b'2 \tuplet 3/2 { cis''8-! fis''8-! e''8-! } \tuplet 3/2 { d''4-! cis''8-! } |
      % 51
      c''4 a''4 g''4 d''4 |
      % 52
      dis''8. e''16 b''8. a''16 g''8. d''16 f''8. e''16 |
      % 53
      e''2~ e''8. e''16 g''8. fis''16 |
      % 54
      fis''2~ fis''8. fis''16 a''8. gis''16 |
      % 55
      gis''2~ gis''8. gis''16 b''8. a''16~ |
      % 56
      a''8. a''16 b''8. a''16~ a''8. a''16 b''8. a''16 |
      % 57
      b''8. a''16 b''8. a''16 b''8. a''16 b''8. a''16 |
    }
    \new Voice {
      \voiceTwo
      % 33
      r4 <d' fis'>4-! <fis' ais'>4 r4 |
      % 34
      r4 <d' fis'>4-! <fis' ais'>4 r4 |
      % 35-36
      s1 |
      s1 |
      % 37
      r4 <d' fis'>4-! <fis' ais'>4 r4 |
      % 38
      r4 <d' fis'>4-! <cis' eis'>4 r4 |
      % 39
      r4 d'4 fis'4 eis'4 |
      % 40
      r4 d'4 fis'4 eis'4 |
      % 41
      r4 e'4 ees'4 d'4 |
      % 42
      c'4 ais4 b2 |
      % 43-44
      s1 |
      s1 |
      % 45
      r4 <d' fis'>4-! <fis' ais'>4 r4 |
      % 46
      r4 <d' fis'>4-! <fis' ais'>4 r4 |
      % 47-48
      s1 |
      s1 |
      % 49
      r4 <d' fis'>4-! <fis' ais'>4 r4 |
      % 50
      r4 <d' fis'>4 <fis' ais'>4 r4 |
      % 51
      c''1~ |
      % 52
      c''2. b'4 |
      % 53
      <g'~ c''>2 <g' cis''>2 |
      % 54
      <a'~ d''>2 <a' dis''>2 |
      % 55
      <b'~ e''>2 <b' f''>2 |
      % 56
      <e'' g''>2 <cis''~ e''~ g''~>2 |
      % 57
      <cis'' e'' g''>1 |
    }
  >>
  \oneVoice
  \bar ".."

  % ---- third main theme (bars 58-65) ----
  % 58
  <fis' a' d''>2 <a' fis''>8.-! d''16-! fis''8-! a''8-! |
  % 59-64
  <<
    {
      \voiceOne
      <d'' d'''>2 <cis'' cis'''>2 |
      <b' b''>2 << a'2 { a''4 \tuplet 3/2 { d''8-! e''8-! fis''8-! } } >> |
      g''4-! fis''4-! e''2-! |
      cis''4( e''4 <g' b' d'' g''>8.-!) fis''16-! g''8-! gis''8-! |
      e''4( g''4 <b' d'' fis'' b''>8.-.) a''16-. b''8-. bis''8-. |
      gis''4( b''4 <e'' fis'' ais'' e'''>4)
    }
    \new Voice {
      \voiceTwo
      fis''4 g''2 fis''4 |
      d''4 e''2 d''4 |
      <a' cis''>4 <a' d''>4 <a' cis''>2 |
      <fis' ais' cis'' fis''>2 s2 |
      <a' cis'' e'' a''>2 s2 |
      <eis'' gis'' cis'''>2 s4
    }
  >>
  \oneVoice
  <d'' fis'' d'''>8-! <cis'' e'' cis'''>8-! |
  % 65
  <b' d'' e'' b''>4. <a' cis'' e'' a''>8 q4 r4 | \bar ".."

  % ---- third interlude (bars 66-77) ----
  % 66-67
  r8. <f' a' d''>16-! <a' d'' f''>8-! <d'' f'' a''>8-!
  <<
    {
      \voiceOne
      <d''~ d'''~>2 |
      <d'' d'''>8.-! <c'' c'''>16-!
    }
    \new Voice {
      \voiceTwo
      <f'' a''>2 |
      <g'' bes''>4
    }
  >>
  \oneVoice
  <bes' bes''>8-! <a' a''>8-! <bes' d'' g''>2 |
  % 68-69
  r8. c''16-! <c'' e''>8-! <c'' e'' g''>8-!
  <<
    {
      \voiceOne
      <c''~ c'''~>2 |
      <c'' c'''>8.-! <bes' bes''>16-!
    }
    \new Voice {
      \voiceTwo
      <e'' g''>2 |
      <f'' a''>4
    }
  >>
  \oneVoice
  <a' a''>8-! <g' g''>8-! <f' f''>4-! <f'' g'' b'' d''' f'''>4-! |
  % 70
  <e'' g'' c''' e'''>4-! <g' bes' c''>8.-! q16-! <f' a' c''>4-! <f' a' c'' f''>4-! |
  % 71
  <e' g' c'' e''>4 \tuplet 3/2 { <g' bes' c''>8 q8 q8 } <f' a' c''>4 <g' c'' ees''>4-! |
  % 72
  <fis' a' d''>4-! <a' c'' d''>8. q16 <g' bes' d''>4-! <g' bes' d'' g''>4-! |
  % 73
  <fis' a' d'' fis''>4-! \tuplet 3/2 { <a' c'' d''>8 q8 q8 } <g' bes' d''>4 <a' d'' f''>4-! |
  % 74
  <gis' b' e''>4-! <b' d'' e''>8. q16 <a' c'' e''>4-! <a' c'' e'' a''>4-! |
  % 75
  <gis' b' e'' gis''>4-! \tuplet 3/2 { <b' d'' e''>8 q8 q8 } <a' c'' e''>4-! <b' d'' e''>8. q16 |
  % 76
  <a' c'' e''>4-! <b' d'' e''>8. q16 <a' c'' e''>4-! <b' d'' e''>8. q16 |
  % 77
  <<
    {
      \voiceOne
      g''2( f''8) r8 \tuplet 3/2 { f'8 f'8 f'8 } |
    }
    \new Voice {
      \voiceTwo
      <a'~ c''~ ees''~>2 <a' c'' ees''>8 s8 s4 |
    }
  >>
  \oneVoice
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Lower staff, upper voice (stems up), bars 1-77
% Clef changes of the whole lower staff are written in this voice.
% Passages that cross into the upper staff are marked with \change Staff.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

lowerStartOne = {
  \clef bass
  \global

  % ---- main theme (bars 1-8) ----
  % 1
  <d fis a d'>2( d'4) cis'4 |
  % 2-6
  s1*5 |
  % 7 (treble clef)
  \clef treble
  s1 |
  % 8
  \clef bass
  s1 |

  % ---- main theme, repeat (bars 9-16) ----
  % 9
  s2 d'2~ |
  % 10
  d'4 e'2 fis'4 |
  % 11
  <b g'>4 cis'2 d'4 |
  % 12
  s1 |
  % 13
  \clef treble
  cis'4 e'4 d'8. fis'16 g'8 gis'8 |
  % 14
  e'4 g'4 fis'8. a'16 b'8 bis'8 |
  % 15
  gis'4 b'4 a'4 \clef bass s4 |
  % 16
  s1 |

  % ---- intermezzo 1 (bars 17-24) ----
  % 17
  a2 b2 |
  % 18
  a4 b4 cis'4 a8. a16 |
  % 19-24
  s1*6 |

  % ---- second main theme (bars 25-32) ----
  % 25
  d'2-. d'2~ |
  % 26
  d'4 e'2 fis'4 |
  % 27
  <b g'>4 cis'2 d'4 |
  % 28
  s1 |
  % 29
  \clef treble
  cis'4 e'4 d'8. fis'16 g'8 gis'8 |
  % 30
  e'4 g'4 fis'8. a'16 b'8 bis'8 |
  % 31
  gis'4 b'4 a'4 \clef bass s4 |
  % 32
  s1 |

  % ---- second interlude (bars 33-57) ----
  % 33
  b2 \tuplet 3/2 { cis'8-! d'8-! e'8-! } \tuplet 3/2 { d'4 cis'8 } |
  % 34
  b2 \tuplet 3/2 { cis'8 d'8 e'8 } \tuplet 3/2 { d'4 cis'8 } |
  % 35 (second half in the upper staff)
  \showStaffSwitch
  \tuplet 3/2 { b4 cis'8 }
  \change Staff = "up" \stemDown \tupletDown
  \tuplet 3/2 { d'4 e'8 } \tuplet 3/2 { fis'4 e'8 } \tuplet 3/2 { a'4 g'8 } |
  % 36 (last triplet back in the lower staff)
  \tuplet 3/2 { fis'4 a'8 } \tuplet 3/2 { b'4 e'8 } \tuplet 3/2 { fis'4 cis'8 }
  \change Staff = "down" \stemUp \tupletUp
  \tuplet 3/2 { \acciaccatura { e'8 } d'4 cis'8 } |
  % 37
  b2 \tuplet 3/2 { cis'8-! d'8-! e'8-! } \tuplet 3/2 { d'4 cis'8 } |
  % 38
  b2 \tuplet 3/2 { gis8-! a8-! b8-! } \tuplet 3/2 { a4 gis8 } |
  % 39
  \tuplet 3/2 { cis'4 a8 } \tuplet 3/2 { fis4 gis8 } \tuplet 3/2 { a4 b8 } \tuplet 3/2 { gis4 d'8 } |
  % 40
  \tuplet 3/2 { cis'4 a8 } \tuplet 3/2 { fis4 gis8 } \tuplet 3/2 { a4 b8 } \tuplet 3/2 { gis4 a8 } |
  % 41-42
  g1~ |
  g1~ |
  % 43
  \tuplet 3/2 { g4 e8 } \tuplet 3/2 { c4 g,8 } \tuplet 3/2 { e,4 g,8 } \tuplet 3/2 { c8 e8 g8 } |
  % 44
  \tuplet 3/2 { c'4 g8 } \tuplet 3/2 { e'4 c'8 } \tuplet 3/2 { g'4 e'8 } \tuplet 3/2 { d'8 e'8 a8 } |
  % 45
  b2 \tuplet 3/2 { cis'8-! d'8-! e'8-! } \tuplet 3/2 { d'4 cis'8 } |
  % 46
  b2 \tuplet 3/2 { cis'8 e'8 d'8 } \tuplet 3/2 { cis'4 d'8 } |
  % 47 (treble clef)
  \clef treble
  \tuplet 3/2 { b4 cis'8 } \tuplet 3/2 { d'4 e'8 } \tuplet 3/2 { fis'4 e'8 } \tuplet 3/2 { a'4 g'8 } |
  % 48
  \tuplet 3/2 { fis'4 a'8 } \tuplet 3/2 { b'4 e'8 } \tuplet 3/2 { fis'4 cis'8 } \tuplet 3/2 { \acciaccatura { e'8 } d'4-! cis'8-! } |
  % 49
  \clef bass
  b2 \tuplet 3/2 { cis'8 d'8 e'8 } \tuplet 3/2 { d'4 cis'8 } |
  % 50
  b2 \tuplet 3/2 { cis'8-! fis'8-! e'8-! } \tuplet 3/2 { d'4 cis'8 } |
  % 51
  c'1~ |
  % 52 (last beat in the upper staff)
  c'4 e'4 d'4 \change Staff = "up" \stemDown g'4 |
  % 53-56
  s1*4 |
  % 57 (in the upper staff, back to the lower staff afterwards)
  b'8. a'16 b'8. a'16 b'8. a'16 b'8. a'16 |
  \hideStaffSwitch
  \change Staff = "down" \stemUp

  % ---- third main theme (bars 58-65) ----
  % 58
  d'2( d'2)~ |
  % 59
  d'4 e'2 fis'4 |
  % 60
  <b g'>4 cis'2 d'4 |
  % 61
  s1 |
  % 62
  \clef treble
  cis'4 e'4 d'8. fis'16 g'8 gis'8 |
  % 63
  e'4 g'4 fis'8. a'16 b'8 bis'8 |
  % 64
  gis'4 b'4 fis'2 |
  % 65
  <e' gis'>4. <a cis' e'>8 <a cis' e'>4 r4 |

  % ---- third interlude (bars 66-77) ----
  \clef bass
  s1*12 |
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Lower staff, lower voice (stems down), bars 1-77
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

lowerStartTwo = {
  % ---- main theme (bars 1-8) ----
  % 1
  s2 <d'~ fis'~>2 |
  % 2
  <b d'~ fis'~>2 <a d' fis'>2 |
  % 3
  <g b d'~ g'>2 <fis a d'>2 |
  % 4
  <e a e'>4-. <a d' fis'>4-. <a cis' e'>2 |
  % 5
  <fis ais cis' e'>2( <b d'>4-.) r4 |
  % 6
  <a cis' e' g'>2( <d' fis'>4-.) r4 |
  % 7
  <cis' eis' gis' b'>2( <fis' ais'>4) <b d' fis' b'>4 |
  % 8
  <gis b e'>4. <a cis' e'>8 <a cis' e'>4 r4 |

  % ---- main theme, repeat (bars 9-16) ----
  % 9
  <d a d'~>2 d'4 cis'4 |
  % 10
  b2 a2 |
  % 11
  g2 fis2 |
  % 12
  <e a e'>4 <a d' fis'>4 <a cis' e'>2 |
  % 13
  <fis ais cis'>2 b4 s4 |
  % 14
  <a cis' e'>2 d'4 s4 |
  % 15
  <eis' gis'>2 fis'4 <g b d' g'>4 |
  % 16
  <g a cis' e'>4. <fis a d'>8 q4 r4 |

  % ---- intermezzo 1 (bars 17-24) ----
  % 17
  d,2 g,2 |
  % 18
  fis,4 g,4 a,2 |
  % 19
  r4 d8. d16 g4 e4 |
  % 20
  fis4 b,8. b,16 e4 a,4 |
  % 21
  <d, d>2 g,2 |
  % 22
  fis,4 e,4 a,2 |
  % 23
  ais,4 fis,8. fis,16 b,4 gis,8. gis,16 |
  % 24
  cis4 cis,4 fis,4 r4 |

  % ---- second main theme (bars 25-32) ----
  % 25
  r8 r16 d16-. fis8-. a8-. d'4 cis'4 |
  % 26
  b2 a2 |
  % 27
  g2 fis2 |
  % 28
  <e a e'>4 <a d' fis'>4 <a cis' e'>2 |
  % 29
  <fis ais cis'>2 b4 s4 |
  % 30
  <a cis' e'>2( d'4) s4 |
  % 31
  <eis' gis'>2( fis'4) <g b d' g'>4 |
  % 32
  <g a cis' e'>4. <fis a d'>8 q4 r4 |

  % ---- second interlude (bars 33-57) ----
  % 33-34
  r4 <d fis>4-! <fis ais>4 r4 |
  r4 <d fis>4-! <fis ais>4 r4 |
  % 35-36
  s1 |
  s1 |
  % 37
  r4 <d fis>4-! <fis ais>4 r4 |
  % 38
  r4 <d fis>4-! <cis eis>4 r4 |
  % 39-40
  s1 |
  s1 |
  % 41
  r4 cis2 <d f>4 |
  % 42
  ees4 e4 f4 fis4 |
  % 43-44
  s1 |
  s1 |
  % 45-46
  r4 <d fis>4-! <fis ais>4 r4 |
  r4 <d fis>4-! <fis ais>4 r4 |
  % 47-48
  s1 |
  s1 |
  % 49-50
  r4 <d fis>4-! <fis ais>4 r4 |
  r4 <d fis>4-! <fis ais>4 r4 |
  % 51
  r4 fis4 g4 a4 |
  % 52
  g1 |
  % 53
  r8. fis16( g8.) a16( bes2)( |
  % 54
  a8.) gis16( a8.) b16( c'2)( |
  % 55
  b8.) ais16( b8.) cis'16( d'2) |
  % 56
  cis'2~ <a~ cis'~>2 |
  % 57
  <g~ a~ cis'~>2 <e g a cis'>2 |

  % ---- third main theme (bars 58-65) ----
  % 58
  r8. d16-! fis8-! a8-! d'4 cis'4 |
  % 59
  b2 a2 |
  % 60
  g2 fis2 |
  % 61
  <a cis' e'>4 <a d' fis'>4 <a cis' e'>2 |
  % 62
  <fis ais cis'>2 b4 s4 |
  % 63
  <a cis' e'>2 d'4 s4 |
  % 64
  <cis' eis' gis'>2 ais'4 a'4 |
  % 65
  s1 |

  % ---- third interlude (bars 66-77) ----
  % 66
  r2 r8. d16 f8-! a8-! |
  % 67
  <g~ bes~ d'~>2 <g bes d'>8. g16 bes8-! d'8-! |
  % 68
  <g c' e' g'>2 r8. c16 e8-! g8-! |
  % 69
  <f~ a~ c'~>2 <f a c'>4 <d f g b>4-! |
  % 70
  <e g c'>4-! <e g c'>8. <e g c'>16 <f a c'>4 <f a c'>4 |
  % 71
  <c e g c'>4 \tuplet 3/2 { <e g c'>8 <e g c'>8 <e g c'>8 } <f a c'>4 <g c' ees'>4 |
  % 72
  <fis a d'>4 <fis a d'>8. <fis a d'>16 <g bes d'>4 <g bes d'>4 |
  % 73
  <d fis a d'>4 \tuplet 3/2 { <fis a d'>8 <fis a d'>8 <fis a d'>8 } <g bes d'>4 <a d' f'>4 |
  % 74
  <gis b e'>4 <gis b e'>8. <gis b e'>16 <a c' e'>4 <a c' e'>4 |
  % 75
  <e gis b e'>4 \tuplet 3/2 { <gis b e'>8 <gis b e'>8 <gis b e'>8 } <a c' e'>4 <gis b e'>8. <gis b e'>16 |
  % 76
  <a c' e'>4 <gis b e'>8. <gis b e'>16 <a c' e'>4 <gis b e'>8. <gis b e'>16 |
  % 77
  <a~ c'~ ees'~ g'(>2 <a c' ees' f')>8 r8 r4 |
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Pedal, bars 1-77
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

pedalStart = {
  \clef bass
  \global

  % ---- main theme (bars 1-8) ----
  d,2 d4 cis4 |
  b,2 a,2 |
  g,2 fis,2 |
  e,4-. d,4-. a,2 |
  fis,2( b,4-.) r4 |
  a,2( d4-.) r4 |
  cis2( fis4-.) b,4-. |
  e2 a,4 r4 |

  % ---- main theme, repeat (bars 9-16) ----
  r8 r16 d,16 fis,8 a,8 d4 cis4 |
  b,2 a,2 |
  g,2 fis,2 |
  e,4-. d,4-. a,2 |
  fis,2( b,4) r4 |
  a,2( d4) r4 |
  cis2( fis4) g4-. |
  a2 d4 r4 |

  % ---- intermezzo 1 (bars 17-24) ----
  R1*8 |

  % ---- second main theme (bars 25-32) ----
  r8 r16 d,16 fis,8 a,8 d4 cis4 |
  b,2 a,2 |
  g,2 fis,2 |
  e,4-. d,4-. a,2 |
  fis,2( b,4) r4 |
  a,2( d4) r4 |
  cis2( fis4) g4 |
  a2 d4 r4 |

  % ---- second interlude (bars 33-57) ----
  % 33-34
  r4 b,4-! fis,4-! r4 |
  r4 b,4-! fis,4-! r4 |
  % 35-36
  R1*2 |
  % 37
  r4 b,4-! fis,4-! r4 |
  % 38
  r4 b,4-! cis4-! r4 |
  % 39-40
  r4 d4 b,4 cis4 |
  r4 d4 b,4 cis4 |
  % 41
  r4 a,4 ais,4 b,4 |
  % 42
  c4 cis4 d4 dis4 |
  % 43
  e4 r4 r2 |
  % 44
  R1 |
  % 45-46
  r4 b,4-! fis,4-! r4 |
  r4 b,4-! fis,4-! r4 |
  % 47
  r4 \tuplet 3/2 { b4 bes8 } \tuplet 3/2 { a4 g8 } \tuplet 3/2 { fis4 e8 } |
  % 48
  \tuplet 3/2 { d4 cis8 } \tuplet 3/2 { b,4 g,8 } \tuplet 3/2 { fis,4-! r8 } \tuplet 3/2 { fis4-! r8 } |
  % 49-50
  r4 b,4-! fis,4-! r4 |
  r4 b,4-! fis,4-! r4 |
  % 51
  r4 d4 e4 fis4 |
  % 52
  g1 |
  % 53
  r8. fis,16( g,8.) a,16( bes,2)( |
  % 54
  a,8.) gis,16( a,8.) b,16( c2)( |
  % 55
  b,8.) ais,16( b,8.) cis16( d2) |
  % 56
  cis2 a,2 |
  % 57
  g,2 e,2 |

  % ---- third main theme (bars 58-65) ----
  % 58
  r8. d,16-! fis,8-! a,8-! d4 cis4 |
  b,2 a,2 |
  g,2 fis,2 |
  e,4( d,4 a,2) |
  fis,2( b,4) r4 |
  a,2( d4) r4 |
  cis2( fis4) b,4 |
  % 65
  e2 a,4 \tuplet 3/2 { g8 f8 e8 } |

  % ---- third interlude (bars 66-77) ----
  % 66
  d2~ d8. c16 bes,8 a,8 |
  % 67
  g,2~ g,8. f16 e8 d8 |
  % 68
  c2~ c8. bes,16 a,8 g,8 |
  % 69
  f,4 a,4 d4 g,4 |
  % 70
  c4 r4 r4 f,4 |
  % 71
  c4 r4 r4 c4 |
  % 72
  d4 r4 r4 g,4 |
  % 73
  d4 r4 r4 d4 |
  % 74
  e4 r4 r4 a,4 |
  % 75
  e4 r4 r2 |
  % 76-77
  R1*2 |
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% bars 78-141: PLACEHOLDER
% To be replaced by the Trio in B-flat (appended to the variables above).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

upperEnd = {}
lowerEndOne = {}
lowerEndTwo = {}
pedalEnd = {}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Score
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\score {
  <<
    \new PianoStaff <<
      \new Staff = "up" <<
        \set Staff.midiInstrument = "church organ"
        \new Voice { \upperStart \upperEnd }
      >>
      \new Staff = "down" <<
        \set Staff.midiInstrument = "church organ"
        \new Voice { \voiceThree \lowerStartOne \lowerEndOne }
        \new Voice { \voiceFour \lowerStartTwo \lowerEndTwo }
      >>
    >>
    \new Staff = "pedalStaff" <<
      \set Staff.midiInstrument = "church organ"
      \new Voice { \pedalStart \pedalEnd }
    >>
  >>

  \layout { \context { \Staff \RemoveEmptyStaves } }
  \midi { }
}
