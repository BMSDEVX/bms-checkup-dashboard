(******************************************************)
(*                                                    *)
(*                Delphi HL7 v2 Library               *)
(*                  for thai Yokk Edit                *)
(*   Copyright (c) 2011-2013 DelphiHL7 Corporation    *)
(*             http://www.delphihl7.com               *)
(*                                                    *)
(******************************************************)
unit diThaiUtil;

{$I diHL7.inc}

interface

uses
{$IFDEF CLR}
  SysUtils, Classes, Math, Contnrs
{$ENDIF}
{$IFDEF WIN32}
  {$IFDEF HAS_UNITSCOPE}
  WinApi.Windows,System.SysUtils, System.Classes, System.Math, System.Contnrs
  {$ELSE ~HAS_UNITSCOPE}
  Windows,SysUtils, Classes, Math, Contnrs
  {$ENDIF ~HAS_UNITSCOPE}
{$ENDIF}
{$IFDEF LINUX}
  SysUtils, Classes, Math, Contnrs
{$ENDIF}
{$IFDEF COMPILER6_UP}
  {$IFDEF HAS_UNITSCOPE}
  ,System.StrUtils
  {$ELSE ~HAS_UNITSCOPE}
  ,StrUtils
  {$ENDIF ~HAS_UNITSCOPE}
{$ENDIF}
;

type
  diRegisterRec = record
    c: TPersistentClass;
    TypeName : AnsiString;
    Version : AnsiString;
  end;

  diRegisterArray = Array Of diRegisterRec;

  TdiClassHelper = class
  private
    RegArray :diRegisterArray;
    
  public
    procedure Add(C:TPersistentClass; TypeName: AnsiString; Version : AnsiString);
    procedure Delete(C:TPersistentClass);
    function GetVersion(C:TPersistentClass):AnsiString;
    function GetTypeNameByClass(C:TPersistentClass):AnsiString;
    function GetTypeNameByClassName(ClassName:AnsiString):AnsiString;
    function GetClass(TypeName: AnsiString;Version:AnsiString):TPersistentClass;
  end;


function EscapedHexToStr(Str: AnsiString): AnsiString;
function StrToEscapedHex(Str: AnsiString): AnsiString;
function TrimRight(Str: AnsiString; TrimStr: AnsiString): AnsiString;
function PosEscape(Str, Delimeter: AnsiString; EscapeChar: AnsiChar): Integer;
procedure ParseStr(MessageStr, Delimeter: AnsiString; EscapeCharacter: AnsiChar; var sl:TStringList);
function DecodeString(const Input: string): string;
function EncodeString(const Input: string): string;

{$IFNDEF COMPILER6_UP}
function AnsiSameStr(const S1, S2: string): Boolean;
function AnsiStartsStr(const ASubText, AText: string): Boolean;
function AnsiEndsStr(const ASubText, AText: string): Boolean;
//function StringReplace(const S, OldPattern, NewPattern: string; Flags: TReplaceFlags): string;
procedure FreeAndNil(var Obj);
{$ENDIF} //COMPILER6_UP

{$IFDEF COMPILER5}
function Utf8Encode(const WS: WideString): AnsiString;
function Utf8Decode(const S: AnsiString): WideString;
function AnsiToUtf8(const S: string): AnsiString;
function Utf8ToAnsi(const S: AnsiString): string;
{$ENDIF}


implementation

type
  TdiEncoding = (deNone, deUTF8BOM,deUTF8noBOM, deUTF16LE, deUTF16BE, deAnsi);

{$IFDEF COMPILER5}

function Utf8Encode(const WS: WideString): AnsiString;
begin
  Result := WS;
end;

function Utf8Decode(const S: AnsiString): WideString;
begin
  Result := S;
end;

function AnsiToUtf8(const S: string): AnsiString;
begin
  Result := Utf8Encode(S);
end;

function Utf8ToAnsi(const S: AnsiString): string;
begin
  Result := Utf8Decode(S);
end;

{$ENDIF}

{$IFNDEF COMPILER7_UP}
function PosEx(const SubStr, S: string; Offset: Cardinal ): Integer;
var
  I,X: Integer;
  Len, LenSubStr: Integer;
begin
  if Offset = 1 then
    Result := Pos(SubStr, S)
  else
  begin
    I := Offset;
    LenSubStr := Length(SubStr);
    Len := Length(S) - LenSubStr + 1;
    while I <= Len do
    begin
      if S[I] = SubStr[1] then
      begin
        X := 1;
        while (X < LenSubStr) and (S[I + X] = SubStr[X + 1]) do
          Inc(X);
        if (X = LenSubStr) then
        begin
          Result := I;
          exit;
        end;
      end;
      Inc(I);
    end;
    Result := 0;
  end;
end;
{$ENDIF}

{$IFNDEF COMPILER6_UP}
function AnsiSameStr(const S1, S2: string): Boolean;
begin
  Result := AnsiCompareStr(S1, S2) = 0;
end;

function AnsiStartsStr(const ASubText, AText: string): Boolean;
begin
  Result := AnsiSameStr(ASubText, Copy(AText, 1, Length(ASubText)));
end;

function AnsiEndsStr(const ASubText, AText: string): Boolean;
var
  SubTextLocation: Integer;
begin
  SubTextLocation := Length(AText) - Length(ASubText) + 1;
  if (SubTextLocation > 0) and (ASubText <> '') and
     (ByteType(AText, SubTextLocation) <> mbTrailByte) then
    Result := AnsiStrComp(Pointer(ASubText), Pointer(@AText[SubTextLocation])) = 0
  else
    Result := False;
end;
{
type
  TReplaceFlags = set of (rfReplaceAll, rfIgnoreCase);

function StringReplace(const S, OldPattern, NewPattern: string;
  Flags: TReplaceFlags): string;
var
  SearchStr, Patt, NewStr: string;
  Offset: Integer;
begin
  if rfIgnoreCase in Flags then
  begin
    SearchStr := AnsiUpperCase(S);
    Patt := AnsiUpperCase(OldPattern);
  end else
  begin
    SearchStr := S;
    Patt := OldPattern;
  end;
  NewStr := S;
  Result := '';
  while SearchStr <> '' do
  begin
    Offset := AnsiPos(Patt, SearchStr);
    if Offset = 0 then
    begin
      Result := Result + NewStr;
      Break;
    end;
    Result := Result + Copy(NewStr, 1, Offset - 1) + NewPattern;
    NewStr := Copy(NewStr, Offset + Length(OldPattern), MaxInt);
    if not (rfReplaceAll in Flags) then
    begin
      Result := Result + NewStr;
      Break;
    end;
    SearchStr := Copy(SearchStr, Offset + Length(Patt), MaxInt);
  end;
end;
}
procedure FreeAndNil(var Obj);
var
  Temp: TObject;
begin
  Temp := TObject(Obj);
  Pointer(Obj) := nil;
  Temp.Free;
end;
{$ENDIF} //COMPILER6_UP



function EscapedHexToStr(Str: AnsiString): AnsiString;
var
  iPos: integer;
begin
  Result:='';
  iPos := 1;
  repeat
    iPos := PosEx('\X', Str, iPos);
    if (iPos > 1) then
      if Str[iPos + 4] = '\' then
      begin
        Str:=Copy(Str, 1,iPos-1)+AnsiChar(Char(StrToInt('$'+Str[iPos+2]+Str[iPos+3])))+Copy(Str, iPos+5,Length(Str));
        Inc(iPos);
      end;
  until (iPos = 0);
  Result := Str;

end;
//------------------------------------------------------------------------------
function StrToEscapedHex(Str: AnsiString): AnsiString;
var
i:integer;
begin
  Result:='';
  for i:=1 to Length(Str) do
  begin
    // check string for thai asichar more than ascii no 251
    if Ord(AnsiChar(Str[i]))>251 then Result:=Result+'\X'+IntToHex(Ord(Str[i]),2)+'\'
    else Result:=Result+Str[i];
  end;
end;

//------------------------------------------------------------------------------

function TrimRight(Str: AnsiString; TrimStr: AnsiString): AnsiString;
begin
  while AnsiEndsStr(TrimStr, Str) do
  begin
    Delete(Str, (Length(Str) - Length(TrimStr)) + 1, Length(TrimStr));
  end;
  Result := Str;
end;

function PosEscape(Str, Delimeter: AnsiString; EscapeChar: AnsiChar): integer;
var
  iPos: integer;
  Durum: Boolean;
begin
  iPos := 1;
  repeat
    Durum := True;
    iPos := PosEx(Delimeter, Str, iPos);
    if (iPos > 1) then
      if Str[iPos - 1] = EscapeChar then
      begin
        Durum := False;
        Inc(iPos, Length(Delimeter));
      end;
  until (Durum);
  Result := iPos;

end;
//------------------------------------------------------------------------------
procedure ParseStr(MessageStr, Delimeter: AnsiString;
  EscapeCharacter: AnsiChar; var sl:TStringList);
var
  iPos : Integer;
  wrd : AnsiString;
begin

  while (PosEscape(MessageStr, Delimeter, EscapeCharacter) > 0) do
  begin
    iPos := PosEscape(MessageStr, Delimeter, EscapeCharacter);
    wrd := StringReplace(Copy(MessageStr, 1, iPos - 1), EscapeCharacter + Delimeter, Delimeter, [rfReplaceAll]);
    sl.Add(wrd);
    MessageStr := Copy(MessageStr, iPos + Length(Delimeter), Length(MessageStr));
  end;

  if Length(MessageStr) > 0 then
    sl.Add(MessageStr);

end;
//------------------------------------------------------------------------------

// exchanges in each character of the given string the low order and high order
// byte to go from LSB to MSB and vice versa.
// EAX contains address of string
procedure StrSwapByteOrder(Str: PWideChar);
{$IFDEF  COMPILER16_UP}
var
  P: PWord;
begin
  P := PWord(Str);
  while P^ <> 0 do
  begin
    P^ := MakeWord(HiByte(P^), LoByte(P^));
    Inc(P);
  end;
{$ELSE}

asm
       PUSH    ESI
       PUSH    EDI
       MOV     ESI, EAX
       MOV     EDI, ESI
       XOR     EAX, EAX // clear high order byte to be able to use 32bit operand below
@@1:
       LODSW
       OR      EAX, EAX
       JZ      @@2
       XCHG    AL, AH
       STOSW
       JMP     @@1


@@2:
       POP     EDI
       POP     ESI
{$ENDIF}
end;


{**
  Detect stream's content encoding by examing first 100k bytes (MaxBufferSize). Result can be:
    UTF-16 BE with BOM
    UTF-16 LE with BOM
    UTF-8 with or without BOM
    ANSI
  Aimed to work better than WideStrUtils.IsUTF8String() which didn't work in any test case here.
  @see http://en.wikipedia.org/wiki/Byte_Order_Mark
}
function DetectEncoding(Stream: TStream): TdiEncoding;
var
  ByteOrderMark: Char;
  BytesRead: Integer;
  Utf8Test: array[0..2] of AnsiChar;
  Buffer: array of Byte;
  BufferSize, i, FoundUTF8Strings: Integer;
const
  UNICODE_BOM = Char($FEFF);
  UNICODE_BOM_SWAPPED = Char($FFFE);
  UTF8_BOM = AnsiString(#$EF#$BB#$BF);
  MinimumCountOfUTF8Strings = 1;
  MaxBufferSize = 100000;

  // 3 trailing bytes are the maximum in valid UTF-8 streams,
  // so a count of 4 trailing bytes is enough to detect invalid UTF-8 streams
  function CountOfTrailingBytes: Integer;
  begin
    Result := 0;
    inc(i);
    while (i < BufferSize) and (Result < 4) do begin
      if Buffer[i] in [$80..$BF] then
        inc(Result)
      else
        Break;
      inc(i);
    end;
  end;

begin
  // Byte Order Mark
  ByteOrderMark := #0;
  if (Stream.Size - Stream.Position) >= SizeOf(ByteOrderMark) then begin
    BytesRead := Stream.Read(ByteOrderMark, SizeOf(ByteOrderMark));
    if (ByteOrderMark <> UNICODE_BOM) and (ByteOrderMark <> UNICODE_BOM_SWAPPED) then begin
      ByteOrderMark := #0;
      Stream.Seek(-BytesRead, soFromCurrent);
      if (Stream.Size - Stream.Position) >= Length(Utf8Test) * SizeOf(AnsiChar) then begin
        BytesRead := Stream.Read(Utf8Test[0], Length(Utf8Test) * SizeOf(AnsiChar));
        if Utf8Test <> UTF8_BOM then
          Stream.Seek(-BytesRead, soFromCurrent);
      end;
    end;
  end;
  // Test Byte Order Mark
  if ByteOrderMark = UNICODE_BOM then
    Result := deUTF16LE
  else if ByteOrderMark = UNICODE_BOM_SWAPPED then
    Result :=  deUTF16BE
  else if Utf8Test = UTF8_BOM then
    Result := deUTF8BOM
  else begin
    { @note Taken from SynUnicode.pas }
    { If no BOM was found, check for leading/trailing byte sequences,
      which are uncommon in usual non UTF-8 encoded text.

      NOTE: There is no 100% save way to detect UTF-8 streams. The bigger
            MinimumCountOfUTF8Strings, the lower is the probability of
            a false positive. On the other hand, a big MinimumCountOfUTF8Strings
            makes it unlikely to detect files with only little usage of non
            US-ASCII chars, like usual in European languages. }

    // if no special characteristics are found it is not UTF-8
    Result := deAnsi;

    // start analysis at actual Stream.Position
    BufferSize := Min(MaxBufferSize, Stream.Size - Stream.Position);

    if BufferSize > 0 then begin
      SetLength(Buffer, BufferSize);
      Stream.ReadBuffer(Buffer[0], BufferSize);
      Stream.Seek(-BufferSize, soFromCurrent);

      FoundUTF8Strings := 0;
      i := 0;
      while i < BufferSize do begin
        if FoundUTF8Strings = MinimumCountOfUTF8Strings then begin
          Result := deUTF8noBOM;
          Break;
        end;
        case Buffer[i] of
          $00..$7F: // skip US-ASCII characters as they could belong to various charsets
            ;
          $C2..$DF:
            if CountOfTrailingBytes = 1 then
              inc(FoundUTF8Strings)
            else
              Break;
          $E0:
            begin
              inc(i);
              if (i < BufferSize) and (Buffer[i] in [$A0..$BF]) and (CountOfTrailingBytes = 1) then
                inc(FoundUTF8Strings)
              else
                Break;
            end;
          $E1..$EC, $EE..$EF:
            if CountOfTrailingBytes = 2 then
              inc(FoundUTF8Strings)
            else
              Break;
          $ED:
            begin
              inc(i);
              if (i < BufferSize) and (Buffer[i] in [$80..$9F]) and (CountOfTrailingBytes = 1) then
                inc(FoundUTF8Strings)
              else
                Break;
            end;
          $F0:
            begin
              inc(i);
              if (i < BufferSize) and (Buffer[i] in [$90..$BF]) and (CountOfTrailingBytes = 2) then
                inc(FoundUTF8Strings)
              else
                Break;
            end;
          $F1..$F3:
            if CountOfTrailingBytes = 3 then
              inc(FoundUTF8Strings)
            else
              Break;
          $F4:
            begin
              inc(i);
              if (i < BufferSize) and (Buffer[i] in [$80..$8F]) and (CountOfTrailingBytes = 2) then
                inc(FoundUTF8Strings)
              else
                Break;
            end;
          $C0, $C1, $F5..$FF: // invalid UTF-8 bytes
            Break;
          $80..$BF: // trailing bytes are consumed when handling leading bytes,
                     // any occurence of "orphaned" trailing bytes is invalid UTF-8
            Break;
        end;
        inc(i);
      end;
    end;
  end;
end;



//-----------------------
// Base64
//-----------------------
const
  EncodeTable: array[0..63] of Char =
    'ABCDEFGHIJKLMNOPQRSTUVWXYZ' +
    'abcdefghijklmnopqrstuvwxyz' +
    '0123456789+/';

  DecodeTable: array[#0..#127] of Integer = (
    Byte('='), 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64,
    64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64,
    64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 62, 64, 64, 64, 63,
    52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 64, 64, 64, 64, 64, 64,
    64,  0,  1,  2,  3,  4,  5,  6,  7,  8,  9, 10, 11, 12, 13, 14,
    15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 64, 64, 64, 64, 64,
    64, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40,
    41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 64, 64, 64, 64, 64);

type
  PPacket = ^TPacket;
  TPacket = packed record
    case Integer of
      0: (b0, b1, b2, b3: Byte);
      1: (i: Integer);
      2: (a: array[0..3] of Byte);
      3: (c: array[0..3] of Char);
  end;

procedure EncodePacket(const Packet: TPacket; NumChars: Integer; OutBuf: PChar);
begin
  OutBuf[0] := EnCodeTable[Packet.a[0] shr 2];
  OutBuf[1] := EnCodeTable[((Packet.a[0] shl 4) or (Packet.a[1] shr 4)) and $0000003f];
  if NumChars < 2 then
    OutBuf[2] := '='
  else OutBuf[2] := EnCodeTable[((Packet.a[1] shl 2) or (Packet.a[2] shr 6)) and $0000003f];
  if NumChars < 3 then
    OutBuf[3] := '='
  else OutBuf[3] := EnCodeTable[Packet.a[2] and $0000003f];
end;

function DecodePacket(InBuf: PChar; var nChars: Integer): TPacket;
begin
  Result.a[0] := (DecodeTable[InBuf[0]] shl 2) or
    (DecodeTable[InBuf[1]] shr 4);
  NChars := 1;
  if InBuf[2] <> '=' then
  begin
    Inc(NChars);
    Result.a[1] := Byte((DecodeTable[InBuf[1]] shl 4) or (DecodeTable[InBuf[2]] shr 2));
  end;
  if InBuf[3] <> '=' then
  begin
    Inc(NChars);
    Result.a[2] := Byte((DecodeTable[InBuf[2]] shl 6) or DecodeTable[InBuf[3]]);
  end;
end;

procedure EncodeStream(Input, Output: TStream);
type
  PInteger = ^Integer;
var
  InBuf: array[0..509] of Byte;
  OutBuf: array[0..1023] of Char;
  BufPtr: PChar;
  I, J, K, BytesRead: Integer;
  Packet: TPacket;
begin
  K := 0;
  repeat
    BytesRead := Input.Read(InBuf, SizeOf(InBuf));
    I := 0;
    BufPtr := OutBuf;
    while I < BytesRead do
    begin
      if BytesRead - I < 3 then
        J := BytesRead - I
      else J := 3;
      Packet.i := 0;
      Packet.b0 := InBuf[I];
      if J > 1 then
        Packet.b1 := InBuf[I + 1];
      if J > 2 then
        Packet.b2 := InBuf[I + 2];
      EncodePacket(Packet, J, BufPtr);
      Inc(I, 3);
      Inc(BufPtr, 4);
      Inc(K, 4);
      if K > 75 then
      begin
        BufPtr[0] := #$0D;
        BufPtr[1] := #$0A;
        Inc(BufPtr, 2);
        K := 0;
      end;
    end;
    Output.Write(Outbuf, BufPtr - PChar(@OutBuf));
  until BytesRead = 0;
end;

procedure DecodeStream(Input, Output: TStream);
var
  InBuf: array[0..75] of Char;
  OutBuf: array[0..60] of Byte;
  InBufPtr, OutBufPtr: PChar;
  I, J, K, BytesRead: Integer;
  Packet: TPacket;

  procedure SkipWhite;
  var
    C: Char;
    NumRead: Integer;
  begin
    while True do
    begin
      NumRead := Input.Read(C, 1);
      if NumRead = 1 then
      begin
        if C in ['0'..'9','A'..'Z','a'..'z','+','/','='] then
        begin
          Input.Position := Input.Position - 1;
          Break;
        end;
      end else Break;
    end;
  end;

  function ReadInput: Integer;
  var
    WhiteFound, EndReached : Boolean;
    CntRead, Idx, IdxEnd: Integer;
  begin
    IdxEnd:= 0;
    repeat
      WhiteFound := False;
      CntRead := Input.Read(InBuf[IdxEnd], (SizeOf(InBuf)-IdxEnd));
      EndReached := CntRead < (SizeOf(InBuf)-IdxEnd);
      Idx := IdxEnd;
      IdxEnd := CntRead + IdxEnd;
      while (Idx < IdxEnd) do
      begin
        if not (InBuf[Idx] in ['0'..'9','A'..'Z','a'..'z','+','/','=']) then
        begin
          Dec(IdxEnd);
          if Idx < IdxEnd then
            Move(InBuf[Idx+1], InBuf[Idx], IdxEnd-Idx);
          WhiteFound := True;
        end
        else
          Inc(Idx);
      end;
    until (not WhiteFound) or (EndReached);
    Result := IdxEnd;
  end;

begin
  repeat
    SkipWhite;
    {
    BytesRead := Input.Read(InBuf, SizeOf(InBuf));
    }
    BytesRead := ReadInput;
    InBufPtr := InBuf;
    OutBufPtr := @OutBuf;
    I := 0;
    while I < BytesRead do
    begin
      Packet := DecodePacket(InBufPtr, J);
      K := 0;
      while J > 0 do
      begin
        OutBufPtr^ := Char(Packet.a[K]);
        Inc(OutBufPtr);
        Dec(J);
        Inc(K);
      end;
      Inc(InBufPtr, 4);
      Inc(I, 4);
    end;
    Output.Write(OutBuf, OutBufPtr - PChar(@OutBuf));
  until BytesRead = 0;
end;

function EncodeString(const Input: string): string;
var
  InStr, OutStr: TStringStream;
begin
  InStr := TStringStream.Create(Input);
  try
    OutStr := TStringStream.Create('');
    try
      EncodeStream(InStr, OutStr);
      Result := OutStr.DataString;
    finally
      OutStr.Free;
    end;
  finally
    InStr.Free;
  end;
end;

function DecodeString(const Input: string): string;
var
  InStr, OutStr: TStringStream;
begin
  InStr := TStringStream.Create(Input);
  try
    OutStr := TStringStream.Create('');
    try
      DecodeStream(InStr, OutStr);
      Result := OutStr.DataString;
    finally
      OutStr.Free;
    end;
  finally
    InStr.Free;
  end;
end;

//----------------------------------------------------------------------------

  { TdiClassHelper }

procedure TdiClassHelper.Add(C: TPersistentClass; TypeName: AnsiString; Version: AnsiString);
begin
  SetLength(RegArray,Length(RegArray)+1);
  RegArray[Length(RegArray)-1].c:=c;
  RegArray[Length(RegArray)-1].TypeName:=TypeName;
  RegArray[Length(RegArray)-1].version:=Version;
  RegisterClass(C);
end;

procedure TdiClassHelper.Delete(C: TPersistentClass);
var
  i:integer;
  bFound : Boolean;
begin
  bFound:=False;

  for i := 0  to  Length(RegArray)-1 do
  begin

    if (not bFound) and (RegArray[i].c=c) then
    begin
      bFound:=True;
      Continue;
    end;

    if bFound then RegArray[i-1]:=RegArray[i];

  end;

  if bFound then
  begin
    SetLength(RegArray,Length(RegArray)-1);
    UnRegisterClass(c);
  end;
end;

function TdiClassHelper.GetClass(TypeName,
  Version: AnsiString): TPersistentClass;
var
  i:integer;
begin
  for i := 0  to  Length(RegArray)-1 do
    if (RegArray[i].TypeName=TypeName) and (RegArray[i].Version=Version)then break;

  Result:=RegArray[i].c;

end;

function TdiClassHelper.GetTypeNameByClass(C: TPersistentClass): AnsiString;
var
  i:integer;
begin
  for i := 0  to  Length(RegArray)-1 do
    if (RegArray[i].c=c) then break;

  Result:=RegArray[i].TypeName;

end;

function TdiClassHelper.GetTypeNameByClassName(
  ClassName: AnsiString): AnsiString;
var
  i:integer;
begin
  for i := 0  to  Length(RegArray)-1 do
    if (RegArray[i].c.ClassName =ClassName) then break;

  Result:=RegArray[i].TypeName;

end;

function TdiClassHelper.GetVersion(C:TPersistentClass):AnsiString;
var
  i:integer;
begin
  for i := 0  to  Length(RegArray)-1 do
    if (RegArray[i].c=c) then break;

  Result:=RegArray[i].version;

end;
{
initialization

finalization
}
end.
