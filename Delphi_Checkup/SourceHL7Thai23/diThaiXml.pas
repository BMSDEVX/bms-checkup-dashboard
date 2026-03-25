(******************************************************)
(*                                                    *)
(*                Delphi HL7 v2 Library               *)
(*                                                    *)
(*   Copyright (c) 2011-2013 DelphiHL7 Corporation    *)
(*             http://www.delphihl7.com               *)
(*                                                    *)
(******************************************************)
unit diThaiXml;

{$I diHL7.inc}

{$IFDEF TRIAL}
  {$DEFINE XML_SUPPORT}
{$ENDIF}

{$IFDEF SINGLE}
{$ENDIF}

{$IFDEF TEAM}
  {$DEFINE XML_SUPPORT}
{$ENDIF}

{$IFDEF SITE}
  {$DEFINE XML_SUPPORT}
{$ENDIF}

{.$DEFINE XML_SUPPORT}

interface
uses
 diThaiUtil,
{$IFDEF CLR}
  SysUtils, Classes, Math, Contnrs
{$ENDIF}
{$IFDEF WIN32}
  {$IFDEF HAS_UNITSCOPE}
  Winapi.Windows,System.SysUtils, System.Classes, System.Math, System.Contnrs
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

const
  ELEMENT_NODE                   = 1;
  ATTRIBUTE_NODE                 = 2;
  TEXT_NODE                      = 3;
  CDATA_SECTION_NODE             = 4;
  ENTITY_REFERENCE_NODE          = 5;
  ENTITY_NODE                    = 6;
  PROCESSING_INSTRUCTION_NODE    = 7;
  COMMENT_NODE                   = 8;
  DOCUMENT_NODE                  = 9;
  DOCUMENT_TYPE_NODE             = 10;
  DOCUMENT_FRAGMENT_NODE         = 11;
  NOTATION_NODE                  = 12;

type

  //TOnTagName = procedure (TagName:AnsiString) of object;
  //TOnAttributePair = procedure (NameSpace,AttrName,AttrValue:AnsiString) of object;

  {
  IdiXmlNode = interface;
  IdiXmlNodeList = interface;
  IdiXmlNodeCollection = interface;
  }


  TdiXmlNode = class;
  TdiXmlNodeClass = class of TdiXmlNode;
  TdiXmlNodeList = class;
  TdiXmlNodeListClass = class of TdiXmlNodeList;
  TdiXmlNodeCollection = class;
  TdiXmlNodeCollectionClass = class of TdiXmlNodeCollection;


  TdiXmlDefinition = class(TObject)
  public
    Name:WideString;
    ClassType : TClass;
    IsCollection : boolean;
    Order : Integer;
    constructor Create; overload;
    constructor Create(FName:WideString; FClassType : TClass; FIsCollection : boolean; FOrder:Integer = -1 ); overload;
  end;

  TdiXmlDefinitionList = class(TObjectList)
  protected
    function GetItem(Index: Integer): TdiXmlDefinition;
    procedure SetItem(Index: Integer; AObject: TdiXmlDefinition);
  public
    function Find(Name: WideString): TdiXmlDefinition;
    property Items[Index: Integer]: TdiXmlDefinition read GetItem write SetItem; default;
  end;


  TdiXmlAttribute = class(TObject)
  public
    NameSpace : WideString; //NameSpace
    Name: WideString; // Attribute name
    Value: WideString; // Attribute value (always as String)
  end;


  TdiXmlAttributeList = class(TObjectList)
  private
    names : TStringList;
  protected

    function GetItem(Index: Integer): TdiXmlAttribute;
    procedure SetItem(Index: Integer; AObject: TdiXmlAttribute);
    function GetAttribute(const Index: Integer): WideString;
    procedure SetAttribute(const Index: Integer; const Value: WideString);
  public
    constructor Create;
    destructor Destroy;override;
    function Find(AttrName: WideString): TdiXmlAttribute;
    function FindValue(AttrValue : WideString): TdiXmlAttribute;
    // Find an Attribute by Name (not case sensitive)
    function Add(AObject: TdiXmlAttribute): Integer;
    function AddAttribute(Name,Value,NameSpace:string): Integer;
    procedure SetNames( const Names: array of WideString);
    procedure AddArray( const Names: array of WideString;const Values: array of WideString);
    function Remove(AObject: TdiXmlAttribute): Integer;
    function IndexOf(AObject: TdiXmlAttribute): Integer;
    procedure Insert(Index: Integer; AObject: TdiXmlAttribute);
    property Items[Index: Integer]: TdiXmlAttribute read GetItem write SetItem; default;
  end;

  TdiXmlAttributeListClass = class of TdiXmlAttributeList;


  TdiXmlNode = class(TPersistent)
  private
    FDefList :TdiXmlDefinitionList;
    function GetAttribute(const AttrName: WideString): WideString; overload;
    procedure SetAttributes(const Value: TdiXmlAttributeList);
    procedure SetAttr(const AttrName: WideString; const Value: WideString);
    //function GetAttribute(const AttrIndex: Integer): String;overload;
    //procedure SetAttr(const AttrIndex: Integer; const Value: String);overload;
  protected
    FAttributes: TdiXmlAttributeList;
    procedure Locate( Node : TdiXMLNode );
  public
    Parent: TdiXmlNode; // NIL only for Root-Node
    NameSpace : String;
    NodeName: WideString; // Node name
    Text: WideString; // Node text
    NodeType : Word;
    ChildNodes: TdiXmlNodeList;// Child nodes, never NIL
    constructor Create; overload;virtual;
    destructor Destroy; override;
    class function TypeName : AnsiString;virtual;
    // Find a childnode by its name
    function Find(Name: WideString): TdiXmlNode; overload;
    // Find a childnode by Name/Attribute
    function Find(Name, Attribute: WideString): TdiXmlNode; overload;
    // Find a childnode by Name/Attribute/Value
    function Find(Name, Attribute, Value: WideString): TdiXmlNode; overload;
    // Return a list of childodes with given Name
    function FindNodes(Name: Widestring ): TdiXmlNodeList; overload;
    function FindNodes(Name: Widestring; AttributeName : WideString ): TdiXmlNodeList; overload;
    function FindNodes(Name: Widestring; Nodes : TdiXmlNodeList ): TdiXmlNodeList; overload;
    function FindNodes(const Names: array of Widestring ): TdiXmlNodeList; overload;
    function FindNodes(const Names: array of Widestring; Nodes : TdiXmlNodeList ): TdiXmlNodeList; overload;
    //function FindNodes( Nodes : TdiXmlNodeList ): TdiXmlNodeList; overload;
    // Returns True if the Attribute exits
    function HasAttribute(const Name: WideString): Boolean; overload;{ virtual;}
    //function HasAttribute(const Name,Value: WideString; ): Boolean; overload;{ virtual;}
    function HasAttribute(const Name, NamespaceURI: WideString): Boolean; overload; {virtual;}
    function HasAttributeValue(const Value: WideString): Boolean; overload; {virtual;}
    // Add a child node and return it
    function AddChild(const Name: WideString): TdiXmlNode; overload;virtual;
    function AddChild( Node : TdiXmlNode) : TdiXmlNode; overload;virtual;

    procedure RegisterChild( Name: WideString; NodeClass: TdiXmlNodeClass; Order: Integer);
    procedure RegisterCollection( Name: WideString; ListObject:TdiXmlNodeCollection; NodeClass: TdiXmlNodeClass; Order: Integer);
    procedure RegisterList( Names: array of WideString; Classes: array of TClass; ListObject: TdiXmlNodeList; Order: Integer);
    function SetText(Value: WideString): TdiXmlNode; virtual;
    function GetAttributes : TdiXmlAttributeList;
    function SetAttribute(const AttrName: WideString; const Value: WideString): TdiXmlNode; virtual;
    property Attributes[const AttrName: WideString]: WideString read GetAttribute write SetAttr; // Attributes of a Node, accessible by attribute name
    property AttributeNodes : TdiXmlAttributeList read GetAttributes write SetAttributes;
  end;

  { TdiXmlNodeList }

  TdiXmlNodeList = class(TPersistent)
  private
    FObjectList:TObjectList;
    FOwner : TdiXmlNode;
    FItemClass : TdiXmlNodeClass;
  protected
    function GetItem(Index: Integer): TdiXmlNode;
    procedure SetItem(Index: Integer; AObject: TdiXmlNode);
  public
    NodeName : String;

    constructor Create; overload; virtual;
    constructor Create(AOwnsObjects: Boolean); overload;
    destructor Destroy; override;
    function Add(AObject: TdiXmlNode): Integer; overload;
    function AddNode(AObject: TdiXmlNode): Integer;
    function Add: TdiXmlNode; overload;
    function Last : TdiXmlNode;
    function Count : Integer;
    procedure Clear;
    function Remove(AObject: TdiXmlNode): Integer;
    procedure Move(CurIndex, NewIndex: Integer);
    function IndexOf(AObject: TdiXmlNode): Integer;
    function Extract(Item: TdiXmlNode): TdiXmlNode;
    procedure Insert(Index: Integer; AObject: TdiXmlNode);
    property Items[Index: Integer]: TdiXmlNode read GetItem write SetItem; default;
    property Owner : TdiXmlNode read FOwner write FOwner;
    property ItemClass : TdiXmlNodeClass read FItemClass write FItemClass;
  end;

  { TdiXmlNodeCollection }
  TdiXmlNodeCollection = class(TdiXmlNodeList)
  public
    function Add(AObject: TdiXmlNode): Integer; overload;
  end;

  TdiXmlDocument = class(TObject)
  private
    FRoot : TdiXmlNode; // There is only one Root Node
    //FOnTagName:TOnTagName;
    //FOnAttributePair:TOnAttributePair;
    FMixedTags : TStringList;
    procedure Parse(var P: PWideChar; Node: TdiXmlNode);
    procedure SetRoot(const Value: TdiXmlNode);
  public
    Ident: String; // Set Ident:='' if you want a compact output
    constructor Create;
    destructor Destroy; override;
    procedure Clear; virtual;
    // Load XML from a file
    procedure LoadFromFile(const FileName: String); virtual;
    // Load XML for a stream
    procedure LoadFromStream(const Stream: TStream); virtual;
    // Encoding is specified in Header-Node
    procedure SaveToStream(const Stream: TStream); virtual;
    procedure SaveToFile(const FileName: String); virtual;
    procedure Walk(Lines: TStrings; Prefix: String; Node: TdiXmlNode);
    //property OnTagName:TOnTagName read FOnTagName write FOnTagName;
    //property OnAttributePair:TOnAttributePair read FOnAttributePair write FOnAttributePair;
    property Root : TdiXmlNode read FRoot write SetRoot; // There is only one Root Node
    //property MixedTags : TStringList read FMixedTags write FMixedTags;
  end;

  {/XML}

function HtmlToString(Html : AnsiString) : AnsiString;
function StringToHtml(Str : AnsiString) : AnsiString;
function NodeCompare(Item1, Item2: Pointer): Integer;


implementation

type

  TdiEncoding = (deNone, deUTF8BOM,deUTF8noBOM, deUTF16LE, deUTF16BE, deAnsi);

  TXMLState=(
      xsNone,
      xsWaitNode,
      xsElementStartTag,
      xsWaitTagName,xsTagName,
      xsWaitAttrName,xsAttributeName, xsWaitEqual, xsWaitAttrValue, xsAttributeValue,
      xsWaitElementEndTag,
      xsElementSelfClosing,
      xsElementEndTag,
      xsCommentBegin,xsComment,xsCommentEnd,
      xsPIBegin,xsPIEnd,
      xsCDataBegin,xsCDataEnd,
      xsNodeValue
      );

  TXMLClass = (xcNone, xcElement, xcComment, xcString, xcCdata, xcDocType, xcProcessInst);

  TdiMapEntry = record
    Html: AnsiString;
    Name: AnsiString;
  end;

const

  WideNull = WideChar(#0);
  WideTabulator = WideChar(#9);
  WideSpace = WideChar(#32);

  HtmlCharacters: array[0..4] of TdiMapEntry = (
    (Html: '&amp;'; Name: '&'),
    (Html: '&gt;';  Name: '>'),
    (Html: '&lt;';  Name: '<'),
    (Html: '&quot;';  Name: '"'),
    (Html: '&apos;';  Name: '''')
    //,(Html: '&nbsp;';  Name: ' ')



    //,(Html: '<escape V="H"/>';  Name: '\H\'),
    //(Html: '<escape V="N"/>';  Name: '\N\'),
    //(Html: '\.br\';  Name: '<escape V=".br"/>')
    );


{

\.spn\	<escape V=".spn"/> 	skip n vertical space
\.in±n\	<escape V=".in±n"/> 	indent n spaces
\.ti±n\	<escape V=".ti±n"/> 	temporarily indent n spaces

 }

 {
Character References
--------------------
The vertical bar character encoding mechanism using \Xxxx\ as a character reference,
and \Zxxx\ to refer to a locally defined character reference is deprecated in the v2.xml encoding.
Instead, the standard XML character reference mechanism &#xxx must be used.

An example:
\Xc9\ditions Lenard

is expressed in v2.xml as
&#xc9;ditions Lenard

For locally defined character references outside that scope, the private area of
Unicode should be addressed.

 }

function NodeCompare(Item1, Item2: Pointer): Integer;
var
  n1,n2 : TdiXmlNode;
  def1,def2: TdiXmlDefinition;
  index1,index2 : integer;
  deflist: TdiXmlDefinitionList;
begin
  Result:=-1;
  n1:= TdiXmlNode(Item1);
  n2:= TdiXmlNode(Item2);
  if not Assigned(n2.Parent) then Exit;
  deflist:= n2.Parent.FDefList;
  def1:= deflist.Find(n1.NodeName);
  def2:= deflist.Find(n2.NodeName);

  index1:= def1.Order;
  index2:= def2.Order;



  if index1 > index2 then Result := 1
  else if index1 = index2 then Result:=-1 {Result := 0}
  else Result := -1;

end;

function HtmlToString(Html : AnsiString) : AnsiString;
var
  l:integer;
begin

  for l:=0 to Length(HtmlCharacters)-1  do
  begin
    Html:=StringReplace(Html,HtmlCharacters[l].Html,HtmlCharacters[l].Name,[rfReplaceAll]);
  end;

  Result:=  Html;
end;


function StringToHtml(Str : AnsiString) : AnsiString;
var
  l:integer;
begin

  for l:=0 to Length(HtmlCharacters)-1 do
  begin
    Str:=StringReplace(Str,HtmlCharacters[l].Name,HtmlCharacters[l].Html,[rfReplaceAll]);
  end;

  Result:=Str;
end;

{
type
  TdiStringBuilder = object
  private
    FData: WideString;
    FLength: Integer;
  public
    procedure Init;
    procedure Add(const s: WideString);
    procedure GetString(var aString: WideString);
    function ToString: WideString;
  end;
}


{ TStringBuilder }
{
procedure TdiStringBuilder.Init;
begin
  FData := '';
  FLength := 0;
end;

procedure TdiStringBuilder.Add(const s: WideString);
var
  anAddLength,
  aNewLength: Integer;
begin
  anAddLength := Length(s);
  if anAddLength = 0 then
    Exit;

  aNewLength := FLength + anAddLength;
  if aNewLength > Length(FData) then
    if aNewLength > 64 then
      SetLength(FData, aNewLength + aNewLength div 4)
    else if aNewLength > 8 then
      SetLength(FData, aNewLength + 16)
    else
      SetLength(FData, aNewLength + 4);

  Move(s[1], FData[FLength + 1], anAddLength*sizeof(WideChar));
  FLength := aNewLength;

end;

procedure TdiStringBuilder.GetString(var aString: WideString);
begin
  SetLength(aString, FLength);
  if FLength > 0 then
    Move(FData[1], aString[1], FLength*SizeOf(WideChar));
end;

function TdiStringBuilder.ToString:WideString;
var
  tmp:WideString;
begin
  GetString(tmp);
  Result:=tmp;
end;
}
{START XML}


{ TdiXmlDocument }

procedure TdiXmlDocument.Clear;
begin
  if Assigned(FRoot) then
  begin
    //FRoot.Free;
    FRoot.ChildNodes.Clear;
    FRoot.AttributeNodes.Clear;
  end else
    FRoot := TdiXmlNode.Create;

  Ident := '  ';
end;

constructor TdiXmlDocument.Create;
begin
  inherited;
  Clear;
  FMixedTags := TStringList.Create;
end;

destructor TdiXmlDocument.Destroy;
begin
  FreeAndNil(FRoot);
  FMixedTags.Free;
  inherited;
end;

procedure TdiXmlDocument.LoadFromFile(const FileName: String);
var
  fs:TFileStream;
begin

  try
    fs:=TFileStream.Create(FileName,fmOpenRead or fmShareDenyNone);
    LoadFromStream(fs);
  finally
    FreeAndNil(fs);
  end;

end;
{
function StrAllocW(Size: Cardinal): PWideChar;
begin
  Size := SizeOf(Cardinal) + (Size * SizeOf(WideChar));
  GetMem(Result, Size);
  PCardinal(Result)^ := Size;
  Inc(PAnsiChar(Result), SizeOf(Cardinal));
end;
}
{
procedure StrDisposeW(Str: PWideChar);
begin
  if Str <> nil then
  begin
    Dec(PAnsiChar(Str), SizeOf(Cardinal));
    FreeMem(Str, Cardinal(Pointer(Str)^));
  end;
end;
}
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


procedure TdiXmlDocument.LoadFromStream(const Stream: TStream);
var
  Lines : PWideChar;
  RawText: PAnsiChar;
  P: PWideChar;
  oTC:  DWord;
  Size,
  BytesRead: Integer;
  enc : TdiEncoding;

begin

  P:=nil;
  Clear; // Release previous nodes (if set)

  //oTC := GetTickCount;
  try
    Stream.Position := 0;
    enc:=DetectEncoding(Stream);
    case enc of
      deUTF8BOM : Stream.Position:=3;
      deUTF8noBOM : Stream.Position:=0;
      deUTF16LE : Stream.Position:=2;
      deUTF16BE : Stream.Position:=2;
      deAnsi: Stream.Position:=0;
    end;

    RawText:={$IFDEF DELPHICOMPILER12_UP} AnsiStrAlloc(Stream.Size-Stream.Position+1) {$ELSE} StrAlloc(Stream.Size-Stream.Position+1) {$ENDIF};
    Stream.Read(RawText^,Stream.Size-Stream.Position);

    case enc of
      deUTF8BOM : Stream.Position:=3;
      deUTF8noBOM : Stream.Position:=0;
      deUTF16LE : Stream.Position:=2;
      deUTF16BE : Stream.Position:=2;
      deAnsi : Stream.Position:=0;
    end;

    Inc(RawText,Stream.Size-Stream.Position);
    RawText^:=#0;
    Dec(RawText,Stream.Size-Stream.Position);
    // Hepsini widestring'e çevir.
    case enc of
      deUTF8BOM,deUTF8noBOM : Lines := PWideChar(UTF8Decode(RawText));
      deUTF16LE : Lines := PWideChar(RawText);
      deUTF16BE : StrSwapByteOrder(PWideChar(RawText));
      deAnsi: Lines := PWideChar(UTF8Decode(AnsiToUtf8(RawText)));
    end;


    P:=Lines;
    Parse(Lines,FRoot);
  finally
    StrDispose(RawText);
  end;
  //raise Exception.Create('Loading time: ' + IntToStr(GetTickCount - oTC) + ' milliseconds.');
end;


procedure TdiXmlDocument.Parse(var P: PWideChar; Node:TdiXmlNode);
const
  spaces = [#32,#9,#10,#13];
  alphas = [Ord('a')..Ord('z'), Ord('A')..Ord('Z'), Ord('_'), Ord(':'), 161..255];
  nums = [Ord('0')..Ord('9'), Ord('.'), Ord('-')];
  hex = nums + [Ord('a')..Ord('f'),Ord('A')..Ord('F')];
  alphanums = alphas + nums;

  publitteral = [#32, {#13, #10,} 'a'..'z', 'A'..'Z', '0'..'9', '-', '''', '"','`',
    '(', ')','[',']','{','}','|','\','~','&',
    '+', ',', '.', '/', ':', '=', '?', ';', '!', '*', '#', '@', '$','^', '_', '%'];

var
 //StartTagName,stoptagname,attrname,attrvalue,nodevalue,ampstr,namespacevalue,ClassName : WideString;
 StartTagName,stoptagname,attrname,attrvalue,nodevalue : AnsiString;//TdiStringBuilder;
 ampstr,namespacevalue,ClassName,AttrNamespace:WideString;
 attrchar:WideChar;
 i:integer;
 tmp:pWideChar;
 comment_return,d: TXMLState;
 xc : TXMLClass;   //  TXMLClass = (xcNone, xcElement, xcComment, xcString, xcCdata, xcDocType, xcProcessInst);
 AttrList : TdiXmlAttributeList;
 Attribute :TdiXmlAttribute;
 Child,TextNode,PINode : TdiXmlNode;
 Mixed : Boolean;
 Definition :TdiXmlDefinition;
 DefClass : TClass;
 TopNode : Boolean;


  function c(index:integer=0) :WideChar;
  var
    t:PWideChar;
  begin
    t:=P;
    Inc(t,index);
    Result:=t^;
  end;

  function NextChar : WideChar;
  begin
    Result:=c(1);
  end;

  procedure EatSpaces;
  begin
    while (AnsiChar(P^) in spaces) do Inc(P);
  end;

begin

  StartTagName:='';//.Init;
  StopTagName:='';//.Init;
  AttrName:='';//;.Init;
  AttrValue:='';//.Init;
  AttrNamespace:='';
  NodeValue:='';//;.Init;
  //AttrList :=TdiXmlAttributeList.Create;

  //AttrNames := TdiWideStringList.Create;
  //AttrValues := TdiWideStringList.Create;


  Mixed:=False;
  d:=xsNone;
  xc :=xcNone;
  TopNode:=False;

  attrchar:=#32;
  tmp:=P;
  comment_return:=xsNone;

  while P^<>#0 do
  begin
    case d of
      xsNone:
        begin
          EatSpaces;

          if c='<' then
          begin
            case NextChar of
              '!':
                begin
                    d:=xsCommentBegin; xc :=xcComment; Inc(P,2);
                end;
              '?': begin StartTagName:=''; d:=xsPIBegin; xc:=xcProcessInst; Inc(P,2); end;
              '/': begin d:=xsElementEndTag; Inc(P,2); end;
              'a'..'z', 'A'..'Z', '_', ':', #161..#255,'0'..'9', '.', '-':
                begin
                  StartTagName:='';{.Init};                  
                  d:=xsElementStartTag; xc:=xcElement; Inc(P);
                end;
            end; // case
          end; // if


        end;


      xsCommentBegin:
       begin
          if c<>'-' then raise Exception.Create('Invalid comment tag, expected ''-'' character. ');
          Inc(P);
          if c<>'-' then raise Exception.Create('Invalid comment tag, expected ''-'' character. ');
          Inc(P);
          EatSpaces;
          d:=xsComment;
       end;

      xsComment:
       begin
          if (c='-') and (NextChar='-') and (c(2)='>') then
          begin
            Inc(P,3);
            d:=xsCommentEnd;
          end else
          begin
            Inc(P); // Comment burda oluþuyor.
            {
            Child:=TdiXmlNode.Create;
            PINode.Parent:=FPI;
            FPI.ChildNodes.Add(PINode);
            PINode.NodeType:= COMMENT_NODE;
            Child:=PINode;
            d:=xsTagName;
            }
          end;
       end;

      xsCommentEnd:
       begin
        d:=comment_return;// xsNone;

       end;

      xsPIBegin:
       begin
          if (c='?') and (NextChar='>') then
          begin
            Inc(P,2);
            d:=xsPIEnd;
          end else
          begin
          //  Inc(P); // PI burda oluþuyor
            Child:=TdiXmlNode.Create;
            Child.NodeType:=PROCESSING_INSTRUCTION_NODE;
            Node.AddChild(Child);  //Node.ChildNodes.Add(Child);
            d:=xsTagName;
          end;

       end;

      xsPIEnd:
       begin
        d:=xsNone;
       end;

      xsElementStartTag:
       begin
          {StartTagName:='';}
          d:=xsTagName;


       end;

      xsTagName:
       begin
         if c=':' then
         begin

            NameSpaceValue := StartTagName;//.ToString;
            StartTagName:='';//.Init;
            {StartTagName:='';}
            Inc(P);
         end else
         if ( ( Ord(c) in alphanums) or ( Ord(c)>255 ) ) then
         begin
            StartTagName:=StartTagName+c;//.Add(c);
            Inc(P);
         end
         else // TagName ended....
         begin
            d:=xsWaitAttrName;
         end;
       end;

      xsWaitAttrName:
       begin
          EatSpaces;
          AttrName:='';//.Init;
          AttrValue:='';//.Init;
          AttrNamespace:='';
          if (Ord(c) in [Ord('/'),Ord('>')]) or ((c='?') and (NextChar='>')) then
          begin
            {
            if (not TopNode) and (xc=xcElement) and  (Node.NodeName=StartTagName.ToString) then
            begin
              TopNode:=True;
              Child:=Node;
            end
            else} if (xc=xcElement) then
            begin
              DefClass:=nil;

              // XML veri türü xsi:type ile deðiþtirilmiþ mi?

              //if AttrList.Find('xsi:type')<>nil {AttrNames.IndexOf('xsi:type')>-1} then
              //begin
              //  ClassName:= AttrList.Find('xsi:type').Value; {AttrValues[ AttrNames.IndexOf('xsi:type') ]};
              //  DefClass:=GetClass(ClassName);
              //end else
              begin
                Definition:=Node.FDefList.Find(StartTagName{.ToString});
                if Definition<>nil then DefClass:=GetClass(Definition.ClassType.ClassName);
              end;

              if DefClass=nil then
                Child:=TdiXmlNode.Create
              else
              begin
                Child:=TdiXmlNodeClass(DefClass).Create;
                Child.AttributeNodes.Clear; // Varsayýlanlarý sil. Olana bak.
              end;

              Child.Parent:=Node;
              Node.ChildNodes.Add(Child);
            end;

            Child.NameSpace:=NameSpaceValue;
            Child.NodeName:=StartTagName{.ToString};
            //Child.AttributeNodes:=AttrList;


            //for i:=0 to AttrList.Count-1 do
            //  Child.AttributeNodes.AddAttribute(AttrList[i].Name,AttrList[i].Value,AttrList[i].NameSpace );
            //AttrNames.Clear;
            //AttrValues.Clear;

            if c='/' then begin d:=xsElementSelfClosing; Inc(P); end
            else if c='>' then
            begin
              d:=xsNodeValue; Inc(P); NodeValue:='';{.Init};
            end
            else if (c='?') and (NextChar='>') then
            begin
              d:=xsPIEnd;
              Inc(P,2);
              NodeValue:='';{.Init};
              xc:=xcNone;
              Child:=nil;
            end;
          end
          else if (Ord(c)<>32 { in alphanums}) then
          begin
            d:= xsAttributeName;
          end;

       end;

      xsAttributeName:
       begin
         if ( (c=':') and (Length(AttrNamespace)=0) ) then
         begin
            AttrNamespace:=AttrName{.ToString};
            AttrName:='';{.Init};
            Inc(P);
         end
         else if ( (c<>' ') and (c<>'='{ in alphanums})) then
         begin
            AttrName:=AttrName+c;//.Add(c);
            Inc(P);
         end
         else // TagName ended....
         begin
            d:=xsWaitEqual;
         end;

       end;

      xsWaitEqual:
       begin
         EatSpaces;
         if c='=' then begin d:=xsWaitAttrValue;Inc(P) end;

       end;

      xsWaitAttrValue:
       begin
         EatSpaces;
         if (c='"') or (c='''') then begin AttrChar:=c; d:=xsAttributeValue; Inc(P); end
         else {if (c in publitteral) then} d:=xsAttributeValue;
       end;

      xsAttributeValue:
       begin
         if AttrChar=c then
         begin
           d:=xsWaitAttrName;

           //AttrList.AddAttribute(AttrName{.ToString},AttrValue{.ToString},AttrNamespace);

           //AttrNames.Add(AttrName.ToString);
           //AttrValues.Add(AttrValue.ToString);
           Inc(P);
         end else
         {if (c in publitteral) then }
         begin
            AttrValue:=AttrValue+c;//.Add(c);
            Inc(P);
         end

         //else // Ne olduðunu bilmediðmiz bir karakter ise onu geç
         //   Inc(P);


       end;

      xsNodeValue:
       begin
         if (c ='<') then
         begin

            //<![CDATA[
            if (c(1)='!') and (c(2)='[') and (c(3)='C') and (c(4)='D') and (c(5)='A') and (c(6)='T') and (c(7)='A') and (c(8)='[') then
            begin
             d:=xsCDataBegin; xc :=xcCdata; Inc(P,9);
            end
            // <!-- Comment

            else if (c(1)='!') and (c(2)='-') and (c(3)='-')  then
            begin
               d:=xsCommentBegin; xc := xcComment; Inc(P,2);
               comment_return:=xsNodeValue;
               //Child.Text:=NodeValue.ToString;
               Continue;
            end

            // Eðer alt node varsa onun Text deðerini alýyoruz.
            else if ((NextChar  <>'/') or (Child.ChildNodes.Count>0)) and (Length(Trim(NodeValue{.ToString}))>0) then
            begin
              TextNode:=TdiXmlNode.Create;
              TextNode.Parent:=Child;
              Child.ChildNodes.Add(TextNode);
              TextNode.NodeName:='';
              TextNode.Text:=NodeValue{.ToString};
              TextNode.NodeType:=TEXT_NODE;
              NodeValue:='';//.Init;
            end
            else
              Child.Text:=NodeValue;//.ToString
            ;


           if NextChar<>'/' then
           begin
            Parse(P,Child);
            Continue;
           end else
            d:=xsNone;

         end
         else if ( (c =#13) or (c=#10) or (c=#9) ) then
         begin
          Inc(P);
         end
         // Birden fazla boþluðu tek boþluk yap.
         else if (c=#32) and (NextChar=#32) then
          Inc(P)
         else { if (c in publitteral) then }
         begin
            if (c='&') then
            begin

               ampstr:='&';
               repeat
                 Inc(P);
                 ampstr:=ampstr+P^;
               until c=';';
               Inc(P);
               NodeValue:=NodeValue+HtmlToString(ampstr); //.Add( HtmlToString(ampstr) );

            end else
            begin
               NodeValue:=NodeValue+c;//.Add(c);
               Inc(P);
            end;
         end;

         //else // Ne olduðunu bilmediðmiz bir karakter ise onu geç
         //   Inc(P);

       end;


      xsElementEndTag:
       begin
         if c='>' then
         begin
            Inc(P);
            //if Assigned(AttrNames) then FreeAndNil(AttrNames);
            //if Assigned(AttrValues) then FreeAndNil(AttrValues);
            Exit; //d:=xsNone;
         end
         else
         if ((c<>#32) or (c<>#9)  { in alphanums}) then
         begin
            StopTagName:=StopTagName+c;//.Add(c);
            Inc(P);
         end
         else
            Inc(P);
       end;

       xsElementSelfClosing:
        begin
          StopTagName:=StartTagName;
          d:=xsElementEndTag;
        end;

       xsCDataBegin:
        begin
          //]]>
          if (c=']') and (c(1)=']') and (c(2)='>') then
          begin
            d:=xsCDataEnd;
            Inc(P,3);
          end else
          //if (c in publitteral) then
          begin
            NodeValue:=NodeValue+c;//.Add(c);
            Inc(P);
          end;
        end;

       xsCDataEnd:
        begin
          d:=xsNodeValue;

        end;


    end; // case of ... end;
  end; //while
  //if Assigned(AttrNames) then FreeAndNil(AttrNames);
  //if Assigned(AttrValues) then FreeAndNil(AttrValues);

  //AttrList.Free;

end; // parse

procedure TdiXmlDocument.SaveToFile(const FileName: String);
var
  Stream: TFileStream;
begin
  Stream := TFileStream.Create(FileName, fmCreate or fmShareDenyNone);
  SaveToStream(Stream);
  Stream.Free;
end;

procedure TdiXmlDocument.SaveToStream(const Stream: TStream);

var
  Lines: TStringList;
  //Encoding: TEncoding;

begin
  Lines := TStringList.Create;


  // Create nodes representation
  Walk(Lines, '', Root);

  Lines.SaveToStream(Stream);

end;

procedure TdiXmlDocument.SetRoot(const Value: TdiXmlNode);
begin
  if Assigned(FRoot) then  FreeAndNil(FRoot);
  FRoot := Value;
end;

procedure TdiXmlDocument.Walk(Lines: TStrings; Prefix: String;
  Node: TdiXmlNode);
var
  Child: TdiXmlNode;
  Attribute: TdiXmlAttribute;
  OriginalPrefix,NodeName: String;
  S: String;
  IsSelfClosing: Boolean;
  i:Integer;
  clazz :TClass;
  Definition : TdiXmlDefinition;
begin
  //if Node.NodeName='xs:annotation' then exit;

  if Length(Node.NodeName)>0 then
    NodeName := Node.NodeName;

  if Node.NodeType=TEXT_NODE then
  begin
     if Length(Node.Text) > 0 then Lines.Add(Node.Text);
     Exit;
  end;

  if Node.NodeType=PROCESSING_INSTRUCTION_NODE then
     S := Prefix + '<?'
  else if Node.NodeType=ELEMENT_NODE then
     S := Prefix + '<';

  S := S + NodeName;

  if Assigned(Node.Parent) then
  begin
    Definition := Node.Parent.FDefList.Find(Node.NodeName);
    if  Assigned(Definition) Then
    begin
       clazz := Definition.ClassType;
       if not (Node.ClassNameIs(Clazz.ClassName)) then
       //  Classes.RegGroups.

         Node.Attributes['xsi:type']:=Node.TypeName;// 'Node.FDefList.Find(Node.NodeName).NodeName';
    end;
  end;


  for i:=0 to Node.FAttributes.Count-1 do
  begin
    Attribute:=Node.FAttributes[i];
    if Length(Attribute.Value)>0 then
      S := S + ' ' + Attribute.Name + '="' + Attribute.Value + '"';
  end;

  if Node.NodeType=PROCESSING_INSTRUCTION_NODE then
    S := S + ' ?';

  IsSelfClosing := (Length(Node.Text) = 0) and (Node.ChildNodes.Count = 0) and
    (Node.NodeType <> PROCESSING_INSTRUCTION_NODE);

  if IsSelfClosing then
    S := S + ' /';

  S := S + '>';


  if Length(Node.Text) > 0 then
    S := S + Node.Text;

  if (Node.ChildNodes.Count = 0) and (Length(Node.Text) > 0) then
  begin
    S := S + '</' + NodeName + '>';
    Lines.Add(S);
  end
  else
  begin
    Lines.Add(S);
    OriginalPrefix := Prefix;
    Prefix := Prefix + Ident;
    for i:=0 to Node.ChildNodes.Count-1 do
    begin
      Child:=Node.ChildNodes[i];
      Walk(Lines, Prefix, Child);
    end;

    if (Node.NodeType <> PROCESSING_INSTRUCTION_NODE) and (not IsSelfClosing) then
      Lines.Add(OriginalPrefix + '</' + NodeName + '>');
  end;
end;

{ TdiXmlDefinition }

constructor TdiXmlDefinition.Create;
begin
  Order := -1;
end;

constructor TdiXmlDefinition.Create(FName: WideString;
  FClassType: TClass; FIsCollection: boolean; FOrder: Integer = -1);
begin
  Name:=FName;
  ClassType :=FClassType;
  IsCollection := FIsCollection;
  Order := FOrder;
end;

{ TdiXmlDefinitionList }

function TdiXmlDefinitionList.Find(Name: WideString): TdiXmlDefinition;
var
  Definition: TdiXmlDefinition;
  i:Integer;
begin
  Result := NIL;

  for i:=0 to Self.Count-1 do
  begin
    Definition:= Self[i];
    if Definition.Name = Name then
    begin
      Result := Definition;
      Break;
    end;
  end;
end;

function TdiXmlDefinitionList.GetItem(Index: Integer): TdiXmlDefinition;
begin
  Result:=TdiXmlDefinition(inherited GetItem(Index));
end;

procedure TdiXmlDefinitionList.SetItem(Index: Integer;
  AObject: TdiXmlDefinition);
begin
  inherited SetItem(Index,AObject);
end;


{ TdiXmlNode }

function TdiXmlNode.AddChild(const Name: WideString): TdiXmlNode;
begin
  Result := TdiXmlNode.Create;
  Result.NodeName := Name;
  Result.Parent := Self;
  ChildNodes.Add(Result);
end;


function TdiXmlNode.AddChild( Node: TdiXmlNode):TdiXmlNode;
begin
  Node.Parent := Self;
  ChildNodes.Add(Node);
  Result:=Node;
end;

constructor TdiXmlNode.Create;
begin
  Parent := NIL;
  NodeName:='';
  Text:='';
  NodeType := ELEMENT_NODE;
  FAttributes := TdiXmlAttributeList.Create;
  FDefList :=TdiXmlDefinitionList.Create;

  ChildNodes := TdiXmlNodeList.Create;
  ChildNodes.Owner:=Self;


end;

destructor TdiXmlNode.Destroy;
begin
  FAttributes.Free;
  FDefList.Free;
  ChildNodes.Free;

  inherited;
end;

function TdiXmlNode.Find(Name: WideString): TdiXmlNode;
var
  Node,Node2: TdiXmlNode;
  i:Integer;
  Definition: TdiXmlDefinition;
begin
  Result := NIL;

  Definition:=FDefList.Find(Name);

  for i:=0 to ChildNodes.Count-1 do
  begin
    Node:=ChildNodes[i];
    if Node.NodeName = Name then
    begin
      Result := Node;
      Break;
    end;
  end;

  If Result=NIL then
  begin

    If Definition<>NIL then
    begin
      //
      Node:=TdiXmlNodeClass( FindClass(Definition.ClassType.ClassName) ).Create;
      Node.NodeName:=Name;
      AddChild(Node);
      Result := Node;
    end;
  end;

end;

function TdiXmlNode.Find(Name, Attribute, Value: WideString): TdiXmlNode;
var
  Node: TdiXmlNode;
  i:Integer;
begin
  Result := NIL;

  for i:=0 to ChildNodes.Count-1 do
  begin
    Node := ChildNodes[i];
    if (Node.NodeName = Name) and (Node.HasAttribute(Attribute)) and
      (Node.Attributes[Attribute] = Value) then
    begin
      Result := Node;
      Break;
    end;
  end;
end;

function TdiXmlNode.Find(Name, Attribute: WideString): TdiXmlNode;
var
  Node: TdiXmlNode;
  i:Integer;
begin
  Result := NIL;

  for i:=0 to ChildNodes.Count-1 do
  begin
    Node := ChildNodes[i];
    if (Node.NodeName = Name) and (Node.HasAttribute(Attribute)) then
    begin
      Result := Node;
      Break;
    end;
  end;
end;

function TdiXmlNode.FindNodes(Name: WideString): TdiXmlNodeList;
var
  Node: TdiXmlNode;
  i: Integer;
begin
  Result := TdiXmlNodeList.Create(False);

  for  i:=0 to ChildNodes.Count-1 do
  begin
    Node := ChildNodes[i];
    if (Node.NodeName = Name) then
      Result.Add(Node);
  end;

end;

function TdiXmlNode.FindNodes(Name: WideString;Nodes:TdiXmlNodeList): TdiXmlNodeList;
var
  Node: TdiXmlNode;
  i: Integer;
begin
  for  i:=0 to ChildNodes.Count-1 do
  begin
    Node := ChildNodes[i];
    if (Node.NodeName = Name) then
      Nodes.Add(Node);
  end;

  Result:=Nodes;

end;

function TdiXmlNode.FindNodes(
  const Names: array of WideString): TdiXmlNodeList;
var
  Node: TdiXmlNode;
  i,j: Integer;
begin
  Result := TdiXmlNodeList.Create(False);

  for  i:=0 to ChildNodes.Count-1 do
  begin
    Node := ChildNodes[i];
    for j :=Low(Names) to High(Names) do
    begin
      if (Node.NodeName = Names[j]) then
        Result.Add(Node);
    end;
  end;

end;

function TdiXmlNode.FindNodes(const Names: array of Widestring;
  Nodes: TdiXmlNodeList): TdiXmlNodeList;
var
  Node: TdiXmlNode;
  i,j: Integer;
begin
  //Assert(Assigned(Nodes),'Nodes not assigned.');
  //Assert(Assigned(Nodes.Owner),'Owner nirde?');

  //if Nodes.Owner"">Self then raise Exception.Create('Nodes.Owner<>Self');
  for  i:=0 to ChildNodes.Count-1 do
  begin
    Node := ChildNodes[i];
    for j :=Low(Names) to High(Names) do
    begin
      if (Node.NodeName = Names[j]) then
        Nodes.Add(Node);
    end;
  end;

  Result:=Nodes;
end;



function TdiXmlNode.FindNodes(Name,
  AttributeName: WideString): TdiXmlNodeList;
var
  Node: TdiXmlNode;
  i: Integer;
begin
  Result := TdiXmlNodeList.Create(False);

  for  i:=0 to ChildNodes.Count-1 do
  begin
    Node := ChildNodes[i];
    if (Node.NodeName = Name) and (Node.HasAttribute(AttributeName)) then
      Result.Add(Node);
  end;

end;

function TdiXmlNode.GetAttribute(const AttrName: WideString): WideString;
var
  Attribute: TdiXmlAttribute;
begin
  Attribute := FAttributes.Find(AttrName);
  if assigned(Attribute) then
    Result := Attribute.Value
  else
    Result := '';
end;

function TdiXmlNode.GetAttributes: TdiXmlAttributeList;
begin
  if not Assigned(FAttributes) then
  FAttributes := TdiXmlAttributeList.Create;

  Result :=FAttributes;
end;

function TdiXmlNode.HasAttribute(const Name: WideString): Boolean;
begin
  Result := Assigned(FAttributes.Find(Name));
end;

function TdiXmlNode.HasAttribute(const Name,
  NamespaceURI: WideString): Boolean;
begin
//ToDo: Burasý yapýlacak;
end;

function TdiXmlNode.HasAttributeValue(const Value: WideString): Boolean;
begin
  Result := Assigned(FAttributes.FindValue(Value));
end;

procedure TdiXmlNode.Locate(Node: TdiXMLNode);
var
  i,index : integer;
  beforestr,afterstr:string;
begin
  Index:=-1;
  for i:=0 to FDefList.Count-1 do
    if FDefList[i].Name=Node.NodeName then index:=i;

  if ChildNodes.Count=0 then Exit;
end;

procedure TdiXmlNode.RegisterChild( Name: WideString; NodeClass : TdiXmlNodeClass; Order : Integer);
var
  n: TdiXmlNode;
begin
  FDefList.Add( TdiXmlDefinition.Create( Name, NodeClass, false,Order) );
  //Result.Parent := Self;
  //n:= NodeClass.Create;
  //n.NodeName:= Name;
  //AddChild(n);
  //ChildNodes.Add(n);
end;

procedure TdiXmlNode.RegisterCollection( Name: WideString;
  ListObject: TdiXmlNodeCollection;
  NodeClass: TdiXmlNodeClass; Order :Integer);
begin
  FDefList.Add( TdiXmlDefinition.Create( Name, NodeClass, true, Order) );
  ListObject.Owner := Self;
  ListObject.ItemClass := NodeClass;
  ListObject.NodeName:= Name;
end;

procedure TdiXmlNode.RegisterList(Names: array of Widestring;
  Classes: array of TClass;
  ListObject: TdiXmlNodeList; Order: Integer);
var
  i:integer;
begin
  Assert(Assigned(ListObject));
  for i:=Low(Names) to High(Names) do
  begin
    FDefList.Add( TdiXmlDefinition.Create( Names[i], Classes[i], true, Order) );
  end;

  ListObject.Owner := Self;
  ListObject.ItemClass := nil;//NodeClass;
  ListObject.NodeName:=''; //Name;

end;

procedure TdiXmlNode.SetAttr(const AttrName, Value: WideString);
begin
  SetAttribute(AttrName, Value);
end;

function TdiXmlNode.SetAttribute(const AttrName, Value: WideString): TdiXmlNode;
var
  Attribute: TdiXmlAttribute;
begin
  Attribute := FAttributes.Find(AttrName); // Search for given name
  if not assigned(Attribute) then // If attribute is not found, create one
  begin
    Attribute := TdiXmlAttribute.Create;
    FAttributes.Add(Attribute);
  end;
  Attribute.Name := AttrName; // this allows "name-style" rewriting
  Attribute.Value := Value;
  Result := Self;
end;

procedure TdiXmlNode.SetAttributes(const Value: TdiXmlAttributeList);
begin
  if Assigned(FAttributes) then FreeAndNil(FAttributes);
  FAttributes := Value;
end;

function TdiXmlNode.SetText(Value: WideString): TdiXmlNode;
begin
  Text := Value;
  Result := Self;
end;

class function TdiXmlNode.TypeName: AnsiString;
begin
  Result :='';
end;

{ TdiXmlAttributeList }

function TdiXmlAttributeList.Find(AttrName: WideString): TdiXmlAttribute;
var
  Attribute: TdiXmlAttribute;
  i:Integer;
begin
  Result := NIL;
  for i:=0 to Self.Count-1 do
  begin
    Attribute:= Self[i];
    if Attribute.Name = AttrName then
    begin
      Result := Attribute;
      Break;
    end;
  end;
end;


function TdiXmlAttributeList.Add(AObject: TdiXmlAttribute): Integer;
begin
  Result := inherited Add(AObject);
end;

function TdiXmlAttributeList.GetItem(Index: Integer): TdiXmlAttribute;
begin
  Result := TdiXmlAttribute(inherited Items[Index]);
end;

function TdiXmlAttributeList.IndexOf(AObject: TdiXmlAttribute): Integer;
begin
  Result := inherited IndexOf(AObject);
end;

procedure TdiXmlAttributeList.Insert(Index: Integer; AObject: TdiXmlAttribute);
begin
  inherited Insert(Index, AObject);
end;

function TdiXmlAttributeList.Remove(AObject: TdiXmlAttribute): Integer;
begin
  Result := inherited Remove(AObject);
end;

procedure TdiXmlAttributeList.SetItem(Index: Integer; AObject: TdiXmlAttribute);
begin
  inherited Items[Index] := AObject;
end;

function TdiXmlAttributeList.GetAttribute(const Index: Integer): WideString;
var
  obj: TdiXmlAttribute;
begin
  Result:='';
  //obj:=Items[Index];
  obj:=Find(Names[Index]);
  if Assigned(obj) then Result:=obj.Value;
end;

procedure TdiXmlAttributeList.SetAttribute(const Index: Integer; const Value: WideString);
var
  obj: TdiXmlAttribute;
begin
  AddAttribute(Names[Index],Value,'');
  //obj:=Items[Index];
  //if Assigned(obj) then obj.Value:=Value;
end;

procedure TdiXmlAttributeList.AddArray(const Names: array of widestring;const Values: array of Widestring);
var
  I : Integer;
  AObject : TdiXmlAttribute;
begin

  Clear;

  for I := Low(Names) to High(Names) do
  begin
      AObject:=TdiXmlAttribute.Create;
      AObject.Name:=Names[I];
      AObject.Value:=Values[I];
      Add(AObject);
  end;

end;


function TdiXmlAttributeList.AddAttribute(Name, Value,
  NameSpace: string): Integer;
var
  a : TdiXmlAttribute;
begin
  a:=Find(Name);
  if not Assigned(a) then
  begin
    a:=TdiXmlAttribute.Create;
    Add(a);
  end;
  a.Name:=Name;
  a.Value:=Value;
  a.NameSpace:=NameSpace;

end;

constructor TdiXmlAttributeList.Create;
begin
  names:=TStringList.Create;
end;

destructor TdiXmlAttributeList.Destroy;
begin
  names.Free;
  inherited;
end;

procedure TdiXmlAttributeList.SetNames(const Names: array of widestring);
var
  i :integer;
begin
  Self.Names.Clear;
  for i:=0 to Length(Names)-1 do Self.Names.Add(Names[i]);

end;

function TdiXmlAttributeList.FindValue(
  AttrValue: WideString): TdiXmlAttribute;
var
  Attribute: TdiXmlAttribute;
  i:Integer;
begin
  Result := NIL;
  for i:=0 to Self.Count-1 do
  begin
    Attribute:= Self[i];
    if Attribute.Value = AttrValue then
    begin
      Result := Attribute;
      Break;
    end;
  end;
end;

{ TdiXmlNodeList }

function TdiXmlNodeList.Add(AObject: TdiXmlNode): Integer;
var
   nCount  : Integer;
   bFound  : Boolean;
   nResult : Integer;
   DefCount: Integer;
begin
   {
   nCount := 0;
   bFound := False;
   DefCount:=0;

   if Assigned(Owner) then DefCount:= Owner.FDefList.Count;

   if (DefCount>0) then
   begin
      // search the list of objects until we find the
      // correct position for the new object we are adding
      while (not bFound) and (nCount < Count) do begin
          if (NodeCompare(Items[nCount],AObject) >= 0) then
            bFound := True
          else
            inc(nCount);
      end;
      if (bFound) then begin
          if (NodeCompare(Items[nCount],AObject) <> 0) then begin
            Insert(nCount,AObject);
            nResult := nCount;
          end else
            nResult := -1;
      end else
          nResult := FObjectList.Add(AObject);
      Add := nResult;
  end
  else
  }
   //Assert(Assigned(Owner));
   //AObject.Parent:=Owner;
   //Owner.AddChild(AObject);
   //AObject.NodeName:=NodeName;
   //Result := Owner.ChildNodes.Add(AObject);
   //Owner.ChildNodes.
   Result := FObjectList.Add(AObject);
end;

function TdiXmlNodeList.Add: TdiXmlNode;
var
  AObject : TdiXmlNode;
begin
  AObject:=TdiXmlNodeClass( FindClass(ItemClass.ClassName) ).Create;
  AObject.Parent:=Owner;
  AObject.NodeName:=NodeName;
  Owner.ChildNodes.Add(AObject);
  //Add(AObject);
  Result:=AObject;
end;

function TdiXmlNodeList.AddNode(AObject: TdiXmlNode): Integer;
begin
  AObject.Parent:=Owner;
  //Owner.ChildNodes.Add(AObject);
  Result:=Owner.ChildNodes.Add(AObject);
end;

procedure TdiXmlNodeList.Clear;
begin
  //Assert(Assigned(FObjectList));
  FObjectList.Clear;
end;

function TdiXmlNodeList.Count: Integer;
begin
  Result:=FObjectList.Count;
end;

constructor TdiXmlNodeList.Create;
begin
  //inherited;
  FObjectList := TObjectList.Create;
end;

constructor TdiXmlNodeList.Create(AOwnsObjects: Boolean);
begin
  //inherited Create;
  FObjectList := TObjectList.Create(AOwnsObjects);
  Assert(Assigned(FObjectList));
end;

destructor TdiXmlNodeList.Destroy;
begin
  FObjectList.Free;
  inherited;
end;

function TdiXmlNodeList.Extract(Item: TdiXmlNode): TdiXmlNode;
begin
  Result := TdiXmlNode(FObjectList.Extract(Item));
end;

function TdiXmlNodeList.GetItem(Index: Integer): TdiXmlNode;
begin
  Result := TdiXmlNode(FObjectList.Items[Index]);
end;

function TdiXmlNodeList.IndexOf(AObject: TdiXmlNode): Integer;
begin
  Result := FObjectList.IndexOf(AObject);
end;

procedure TdiXmlNodeList.Insert(Index: Integer; AObject: TdiXmlNode);
begin
  FObjectList.Insert(Index, AObject);
end;


function TdiXmlNodeList.Last: TdiXmlNode;
begin
  Result:=TdiXmlNode(FObjectList.Last);
end;

procedure TdiXmlNodeList.Move(CurIndex, NewIndex: Integer);
begin
  FObjectList.Move(CurIndex, NewIndex);
end;

function TdiXmlNodeList.Remove(AObject: TdiXmlNode): Integer;
begin
  Result := FObjectList.Remove(AObject);
end;

procedure TdiXmlNodeList.SetItem(Index: Integer; AObject: TdiXmlNode);
begin
  FObjectList.Items[Index] := AObject;
end;

{ TdiXmlNodeCollection }

function TdiXmlNodeCollection.Add(AObject: TdiXmlNode): Integer;
var
   nCount  : Integer;
   bFound  : Boolean;
   nResult : Integer;
   DefCount: Integer;
begin
   nCount := 0;
   bFound := False;
   DefCount:=0;

   if Assigned(Owner) then DefCount:= Owner.FDefList.Count;

   if (DefCount>0) then
   begin
      // search the list of objects until we find the
      // correct position for the new object we are adding
      while (not bFound) and (nCount < Count) do begin
          if (NodeCompare(Items[nCount],AObject) >= 0) then
            bFound := True
          else
            inc(nCount);
      end;
      if (bFound) then begin
          if (NodeCompare(Items[nCount],AObject) <> 0) then begin
            Insert(nCount,AObject);
            nResult := nCount;
          end else
            nResult := -1;
      end else
          nResult := FObjectList.Add(AObject);
      Add := nResult;
  end
  else
    Result := FObjectList.Add(AObject);
end;



end.






