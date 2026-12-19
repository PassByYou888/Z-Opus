{ ****************************************************************************** }
{ * Opus.Define.inc                                                          * }
{ * ------------------------------------------------------------------------ * }
{ * Compiler switches shared by every unit of the standalone Z-Opus library. * }
{ *                                                                          * }
{ * This include replaces the legacy framework include that the original     * }
{ * sources pulled from the larger SDK. It keeps only the switches needed    * }
{ * by a CELT-only Opus codec, so the library depends on nothing outside its * }
{ * src folder plus the standard RTL (System, SysUtils, Classes, Math).      * }
{ *                                                                          * }
{ *                                                                          * }
{ * Both FPC 3.2.2 (Lazarus) and Delphi 13 are configured from this file.    * }
{ ****************************************************************************** }

{$IFDEF FPC}

  { Delphi dialect: default parameters, inline, and dynamic array conventions. }
  {$MODE DELPHI}

  {$MODESWITCH AdvancedRecords}
  {$MODESWITCH NestedProcVars}
  {$MODESWITCH NESTEDCOMMENTS}
  {$COPERATORS OFF}
  {$GOTO ON}
  {$INLINE ON}
  {$MACRO ON}

  { Float builds must tolerate denormal intermediates on both compilers. }
  {$IEEEERRORS OFF}

  { Natural record alignment, 32-bit enums and UTF-8 source files. }
  {$PACKRECORDS C}
  {$PACKENUM 4}
  {$CODEPAGE UTF8}

  { Fixed-size integer and single-precision math is intentional. Range and
    overflow checks stay off so FPC and Delphi take identical numeric paths. }
  {$R-}
  {$Q-}
  {$I-}
  {$S-}

  {$STACKFRAMES OFF}
  {$OPTIMIZATION LEVEL2}

{$ELSE FPC}

  { Delphi branch. Format tags are read and written byte by byte, so nothing
    depends on the UnicodeString or AnsiString memory layout. }
  {$H+}
  {$Q-}
  {$R-}
  {$I-}
  {$B-}
  {$J-}
  {$T-}
  {$X+}
  {$MINENUMSIZE 4}
  {$WARN WIDECHAR_REDUCED OFF}
  {$WARN SYMBOL_DEPRECATED OFF}

{$ENDIF FPC}

{ The static tables and byte-order helpers assume a little-endian target. }
{$IFDEF FPC_BIG_ENDIAN}
  {$MESSAGE FATAL 'Z-Opus requires a little-endian target'}
{$ENDIF FPC_BIG_ENDIAN}

{$POINTERMATH ON}