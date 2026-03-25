(******************************************************)
(*                                                    *)
(*                Delphi HL7 v2 Library               *)
(*                                                    *)
(*   Copyright (c) 2011-2013 DelphiHL7 Corporation    *)
(*             http://www.delphihl7.com               *)
(*                                                    *)
(******************************************************)
///	<summary>
///	  Base classes
///	</summary>
unit diHL7ThaiBase;

{$I diHL7.inc}

{$IFNDEF TRIAL OR SINGLE OR TEAM OR SITE }
  {$DEFINE SITE}
{$ENDIF}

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

uses diThaiUtil,
{$IFDEF XML_SUPPORT}
  diThaiXml,
{$ENDIF}



{$IFDEF CLR}
  SysUtils, Classes, Math, Contnrs
{$ENDIF}
{$IFDEF WIN32}
  {$IFDEF HAS_UNITSCOPE}
    Winapi.Windows, System.SysUtils, System.Classes, System.Math, System.Contnrs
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

  ///	<summary>
  ///	  Message Information.
  ///	</summary>
  TdiMessageInfo = record
    FieldSeparator: AnsiString;
    EncodingCharacters: AnsiString;
    ProcessingID: AnsiString;
    MessageControlID: AnsiString;
    MessageType: AnsiString;
    Version: AnsiString;
  end;


  //---------------------------------------------------------------
  TdiDefinition = class(TObject)
  public
    Name:String;
    ClassType : TClass;
    IsCollection : boolean;
    Min : Integer;
    Max : Integer;
    Length :Integer;
    Order : Integer;
    TypeDefIndex :  Integer;
    constructor Create; overload;
    constructor Create( Name:String; ClassType : TClass; Minimum : Integer=0; Maximum : Integer=-1; TypeDefIndex:Integer = -1 ); overload;
  end;

  //---------------------------------------------------------------

  TdiDefinitionList = class(TObjectList)
  protected
    function GetItem(Index: Integer): TdiDefinition;
    procedure SetItem(Index: Integer; AObject: TdiDefinition);
  public
    function Find(Name: String): TdiDefinition;
    function Add(Name:String; ClassType : TClass; Minimum : Integer=0;
             Maximum : Integer=-1; TypeDefIndex:Integer = -1 ): TdiDefinition; overload;
    property Items[Index: Integer]: TdiDefinition read GetItem write SetItem; default;
  end;

  //--------------------------------------------------------------------

  TdiNodeList=class;
  TdiNodeData = class;
  TdiNode = class;
  TdiNodeClass = class of TdiNode;


  ///	<summary>
  ///	  Base class
  ///	</summary>
  TdiNode = class(TPersistent)
  private
    FName : AnsiString;
    FChilds: TdiNodeList;
    FDefinitions: TdiDefinitionList;
    FParentNode : TdiNode;
  protected
    function GetChildNodes: TdiNodeList;
    function FindNode(const Name : AnsiString; const Index : Integer=0) : TdiNode;
    function GetNodeCount(const Name : AnsiString) : Integer;
    function GetStructure(const Name : AnsiString; const Index : Integer=0) : TdiNode;
    procedure SetStructure(const Name : AnsiString; const Index : Integer; Value : TPersistent);
    function GetLevel: Integer;
    function GetRootNode : TdiNode;
    class function GetTypeName : AnsiString; virtual;
    class function GetClassType(TypeName: AnsiString ) : TdiNodeClass; virtual;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    procedure Init; virtual;
    ///	<summary>
    ///	  <para>
    ///	    Wraps a message to provide access to fields using a terse location
    ///	    specification syntax.
    ///	  </para>
    ///	  <para>
    ///	    For example:
    ///	  </para>
    ///	  <para>
    ///	    message.Terser('MSH-13-1').AsString:= '123';
    ///	  </para>
    ///	  <para>
    ///	    can be used instead of message.MSH.Sequencenumber.AsString:='123';
    ///	  </para>
    ///	</summary>
    ///	<param name="Path">
    ///	  The syntax of a location spec is as follows: location_spec:
    ///	  segment_path_spec "-" field ["(" rep ")"] ["-" component ["-"
    ///	  subcomponent]] ... where rep, field, component, and subcomponent are
    ///	  integers (representing, respectively, the field repetition (starting
    ///	  at 1), and the field number, component number, and subcomponent
    ///	  numbers (starting at 1). Omitting the rep is equivalent to specifying
    ///	  1.
    ///	</param>
    function Terser(Path: AnsiString):TdiNodeData;
    property Name : AnsiString read FName write FName;
    property Definitions : TdiDefinitionList read FDefinitions ;
    property ParentNode: TdiNode read FParentNode; //GetParentNode;
  end;


  TdiNodeList = class(TObjectList)
  private
    _ParentNode : TdiNode;
    function GetNode(Index: Integer):TdiNode;
    procedure SetNode(Index: Integer;Value:TdiNode);
  public
    function First: TdiNode;
    function Last: TdiNode;
    function Add(const Node: TdiNode): Integer;
    procedure Delete(const Index: Integer); //overload;
    //function Delete(const Name: AnsiString): Integer; overload;
    function Remove(const Node: TdiNode): Integer;
    //function Delete(const Name, NamespaceURI: DOMString): Integer; overload;
    property Nodes[Index: Integer]: TdiNode read GetNode write SetNode; default;

  end;

  TdiMessage =class;

  TdiNodeData = class(TdiNode)
  private
    FValue : AnsiString;
    function GetAsBase64: AnsiString;
    function GetAsString: AnsiString;
    procedure SetAsBase64(const Value: AnsiString);
    procedure SetAsString(const Value: AnsiString);
    function GetMessage : TdiMessage;
    function GetSegmentSeparator: AnsiString;
    function GetFieldSeparator: AnsiString;
    function GetComponentSeparator: AnsiString;
    function GetRepetitionSeparator: AnsiString;
    function GetSubcomponentSeparator: AnsiString;
    function GetEscapeCharacter: AnsiChar;

  public
    property Value : AnsiString read FValue write FValue;
    property AsString : AnsiString read GetAsString write SetAsString;
    property AsBase64 : AnsiString read GetAsBase64 write SetAsBase64;
  end;

  TdiNodeDataClass = class of TdiNodeData;

  TdiSegment =class(TdiNode)
  protected
    procedure Parse(MsgStr:AnsiString; mi:TdiMessageInfo);
  end;

  TdiSegmentClass = class of TdiSegment;

  TdiSegmentList =class(TdiSegment)
  end;

  TdiSegmentListClass = class of TdiSegmentList;

  ///	<summary>
  ///	  Segment group
  ///	</summary>
  TdiSegmentGroup = class(TdiSegmentList)
  protected
    procedure Locate(var Segments: TStringList; var SegmentIndex: Integer; mi: TdiMessageInfo);
    function GetSegmentList(SegmentName : AnsiString):TdiSegmentList;
    function GetSegmentCount(SegmentName : AnsiString):Integer;
    function Find(SegmentName : AnsiString;RepCount:Integer {$IFDEF SUPPORTS_DEFAULTPARAMS} = 0 {$ENDIF}):TdiSegment;
  end;

  TdiSegmentGroupClass =class of TdiSegmentGroup;


  ///	<summary>
  ///	  File content type.
  ///	</summary>
  TdiFileType = (
    ///	<summary>
    ///	  When using LoadFromFile, LoadFromSteam methods, checks file content.For
    ///	  SaveToFile, SaveToStream methods behaves like ftER7.
    ///	</summary>
    ftAuto,

    ///	<summary>
    ///	  File Type ER7
    ///	</summary>
    ftER7,

    ///	<summary>
    ///	  File Type XML.
    ///	</summary>
    ftXML
  );

  ///	<summary>
  ///	  A HL7 Message base class
  ///	</summary>
  TdiMessage =class(TdiSegmentGroup)
  private
    FSegmentSeparator: AnsiString;
    FFieldSeparator: AnsiString;
    FComponentSeparator: AnsiString;
    FRepetitionSeparator: AnsiString;
    FSubcomponentSeparator: AnsiString;
    FEscapeCharacter: AnsiChar;
    FTrimBlankSeparators : Boolean;
    //FShowErrorForNonStandardDefinitions : Boolean;

    function  BuildER7: AnsiString;
    function BuildXML: AnsiString;
    {$IFDEF XML_SUPPORT}
    procedure XMLtoER7(Stream: TStream);
    procedure ParseXML(Str: AnsiString);
    {$ENDIF}
    procedure  ClearSegments;
  protected
    MessageType : AnsiString;
    TriggerEvent : AnsiString;
    ProcessingID : AnsiString;
    HL7Version : AnsiString;
    procedure ParseHL7(Str: AnsiString);
    function InitMsg : AnsiString;
  public
    constructor Create;
    destructor Destroy; override;

    ///	<summary>
    ///	  Read message from file. If the FileType parameter is not given, then
    ///	  the message loaded using the ftAuto type.
    ///	</summary>
    procedure LoadFromFile(const FileName: AnsiString;FileType : TdiFileType=ftAuto);

    ///	<summary>
    ///	  Save message to file. If the FileType parameter is not given, then the
    ///	  message loaded using the ftAuto type.
    ///	</summary>
    procedure SaveToFile(const FileName: AnsiString;FileType : TdiFileType=ftAuto);

    ///	<summary>
    ///	  Read message from stream. If the FileType parameter is not given, then
    ///	  the message loaded using the ftAuto type.
    ///	</summary>
	  procedure LoadFromStream(const Stream: TStream;FileType : TdiFileType=ftAuto);


    ///	<summary>
    ///	  Save message to stream. If the FileType parameter is not given, then the
    ///	  message loaded using the ftAuto type.
    ///	</summary>
	  procedure SaveToStream(const Stream: TStream;FileType : TdiFileType=ftAuto);

    ///	<summary>
    ///	  Gets/Sets HL7 Message with ER7 format
    ///	</summary>
    property AsString: AnsiString read BuildER7 write ParseHL7;

    ///	<summary>
    ///	  Gets/Sets HL7 Message with XML format
    ///	</summary>
    {$IFDEF XML_SUPPORT}
	  property AsXML: AnsiString read BuildXML write ParseXML;
    {$ENDIF}

    ///	<summary>
    ///	  Define segment separator. Default : #13
    ///	</summary>
	  property SegmentSeparator : AnsiString read FSegmentSeparator write FSegmentSeparator;

    ///	<summary>
    ///	  Define field separator. Default : |
    ///	</summary>
	  property FieldSeparator : AnsiString read FFieldSeparator write FFieldSeparator;

    ///	<summary>
    ///	  Define component separator. Default : &amp;
    ///	</summary>
  	property ComponentSeparator : AnsiString read FComponentSeparator write FComponentSeparator;

    ///	<summary>
    ///	  Define repetition separator. Default : ~
    ///	</summary>
	  property RepetitionSeparator : AnsiString read FRepetitionSeparator write FRepetitionSeparator;

    ///	<summary>
    ///	  Define subcomponent separator. Default : ^
    ///	</summary>
	  property SubcomponentSeparator : AnsiString read FSubcomponentSeparator write FSubcomponentSeparator;

    ///	<summary>
    ///	  Define escape character. Default : \
    ///	</summary>
	  property EscapeCharacter : AnsiChar read FEscapeCharacter write FEscapeCharacter;

    ///	<summary>
    ///	  Trim blank field,component,subcomponent separators
    ///	</summary>
    property TrimBlankSeparators : Boolean read  FTrimBlankSeparators write FTrimBlankSeparators;    


  end;

  TdiMessageClass =class of TdiMessage;


///	<summary>
///	  <para>
///	    Gets message information.
///	  </para>
///	  <para>
///	    TdiMessageInfo = record<br />   FieldSeparator: AnsiString;<br />  
///	    EncodingCharacters: AnsiString;<br />   ProcessingID: AnsiString;
///	    <br />   MessageControlID: AnsiString;<br />   MessageType: AnsiString;
///	    <br />   Version: AnsiString;<br />end;
///	  </para>
///	</summary>
function GetMessageInfo(Message: AnsiString): TdiMessageInfo;

procedure diRegisterClass(C:TPersistentClass; TypeName : AnsiString; Version: AnsiString);
procedure diUnRegisterClass(C:TPersistentClass);

implementation


var
  diClassHelper : TdiClassHelper;

{$IFDEF TRIAL}

var
  _A012:Byte=0;
  _DA12:Double=0;

procedure _DC0587;
begin
  if  _DA12 <> Date then begin _A012:=0; _DA12 := Date end;
  if _A012>10 then raise Exception.Create('Trial limit has been reached.');
  if  _DA12 = Date then Inc(_A012);;
end;

{$ENDIF}
  

function GetMessageInfo(Message: AnsiString): TdiMessageInfo;

  function Parse(Count: Integer): AnsiString;
  var
    I, iPos: Integer;
    T: AnsiString;
    Str: AnsiString;
    Delim, Escape: AnsiChar;
  begin
    Str := Message;
    Delim := Str[4];
    Escape := Str[7];
    Str := Str + Delim;
    for I := 1 to Count do
    begin
      iPos := PosEscape(Str, Delim, Escape);
      T := Copy(Str, 0, iPos - 1);
      Str := Copy(Str, iPos + 1, Length(Str));
    end;
    Result := T;
  end;

begin
  if not AnsiStartsStr('MSH', Message) then
    raise Exception.Create('Invalid message, must be start with ''MSH'' ');

  if Length(Message) <= 10 then
    Raise Exception.Create('Invalid message, can not identified message.');

  if Pos(#13, Message) >= 1 then
    Message := Copy(Message, 1, Pos(#13, Message) - 1);

  Result.FieldSeparator := Copy(Message, 4, 1);
  Result.EncodingCharacters := Copy(Message, 5, 4);
  Result.MessageType := Parse(9);
  Result.MessageControlID := Parse(10);
  Result.ProcessingID := Parse(11);
  Result.Version := Parse(12);

end;


{ TdiDefinition }

constructor TdiDefinition.Create;
begin

end;

constructor TdiDefinition.Create(Name:String; ClassType : TClass;
         Minimum : Integer=0; Maximum : Integer=-1; TypeDefIndex: Integer = -1);
begin
  Self.Name:=Name;
  Self.ClassType :=ClassType;
  //IsCollection := FIsCollection;
  Min := Minimum;
  Max := Maximum;
  //Order := Order;
  Self.TypeDefIndex:=TypeDefIndex;
end;

{ TdiDefinitionList }

function TdiDefinitionList.Add(Name:String; ClassType : TClass;
      Minimum : Integer=0; Maximum : Integer=-1; TypeDefIndex: Integer = -1 ): TdiDefinition;
var
  d: TdiDefinition;
begin
   if Find(Name)<>nil then raise Exception.CreateFmt('Definition : %s already exists.',[Name]);
   d:= TdiDefinition.Create(Name,ClassType,Minimum,Maximum,TypeDefIndex);
   Self.Add(d);
   Result :=d;
end;

function TdiDefinitionList.Find(Name: String): TdiDefinition;
var
  Definition: TdiDefinition;
  i,nIndex:Integer;
begin
  Result := nil;
  nIndex:=StrToIntDef(Name,-1);

  for i:=0 to Self.Count-1 do
  begin
    Definition:= Self[i];
    if (Definition.Name = Name) or (nIndex=i) then
    begin
      Result := Definition;
      Break;
    end;
  end;
end;

function TdiDefinitionList.GetItem(Index: Integer): TdiDefinition;
begin
  Result:=TdiDefinition(inherited GetItem(Index));
end;

procedure TdiDefinitionList.SetItem(Index: Integer;
  AObject: TdiDefinition);
begin
  inherited SetItem(Index,AObject);
end;




{ TdiNodeList }

function TdiNodeList.Add(const Node: TdiNode): Integer;
var
  Parent,tmp : TdiNode;
  DefList : TdiDefinitionList;
  bFound : Boolean;
  nCount, DefIndex, ListIndex, nResult : Integer;
begin
  if Assigned(Node.ParentNode) then
    Parent:=Node.ParentNode
  else
    Parent:=_ParentNode;

  DefList:=Parent.Definitions;

  
  if (DefList.Count=0) or (DefList.Find(Node.Name)=nil) then

    Result:=inherited Add(Node)

  else
  begin
     bFound :=False;
     nCount :=0;

     DefIndex:= DefList.IndexOf( DefList.Find(Node.Name) );

     while (not bFound) and (nCount <  Count) do
     begin

        tmp:=TdiNode(Items[nCount]);
        ListIndex := DefList.IndexOf( DefList.Find(tmp.Name) ) {DefList.Find(Node.NodeName)} ;

        if (ListIndex > DefIndex) then
           bFound := True
        else
           inc(nCount);
     end;

     //if (bFound) then
     //begin
        //if (ListIndex <> DefIndex) then
        begin //(NodeCompare(Items[nCount],AObject) <> 0)
           inherited Insert(nCount,Node);
           nResult := nCount;
        end;
        //else
        //    nResult := -1;
     //end
     //else
     //     nResult := FList.Add(Node);

     Add := nResult;


  end;

end;


procedure TdiNodeList.Delete(const Index: Integer);
begin
  inherited Delete(Index);
end;

function TdiNodeList.First: TdiNode;
begin
  Result := TdiNode(inherited First);
end;

function TdiNodeList.GetNode(Index: Integer): TdiNode;
begin
  Result := TdiNode(inherited Items[Index]);
end;


function TdiNodeList.Last: TdiNode;
begin
  Result := TdiNode(inherited Last);
end;

function TdiNodeList.Remove(const Node: TdiNode): Integer;
begin
  Result := inherited Remove(Node);
end;

procedure TdiNodeList.SetNode(Index: Integer; Value: TdiNode);
begin
  Items[Index]:=Value;
end;

{ TdiNode }

constructor TdiNode.Create;
begin
  inherited;
  FDefinitions:=TdiDefinitionList.Create;
  Init;  
end;

destructor TdiNode.Destroy;
begin
  FDefinitions.Free;
  if Assigned(FChilds) then FChilds.Free;
  inherited;
end;

function TdiNode.FindNode(const Name: AnsiString;
  const Index: Integer): TdiNode;
var
  i,nCount,nIndex:Integer;
begin
  Result:=nil;
  nCount:=0;

  for i:=0 to GetChildNodes.Count-1 do
  begin

    if ( (TdiNode(GetChildNodes[i]).Name=Name) )
       //or
       //( (nIndex =i) and (nIndex>-1) )
    then
    begin

      if (nCount=Index) then
      begin
         Result:=TdiNode(GetChildNodes[i]);
         Break;
      end
      else
         Inc(nCount);

    end;

  end;

end;

function TdiNode.GetChildNodes: TdiNodeList;
begin
  if not Assigned(FChilds) then
  begin
    FChilds := TdiNodeList.Create;//(Self);
    FChilds._ParentNode:=Self;
  end;

	Result := FChilds;
end;

class function TdiNode.GetClassType(TypeName: AnsiString): TdiNodeClass;
begin
Result :=Nil;
end;

function TdiNode.GetLevel: Integer;
var
  Node: TdiNode;
begin
  Result := 0;
  Node := ParentNode;
  while Node <> nil do
  begin
    Inc(Result);
    Node := Node.ParentNode;
  end;
end;

function TdiNode.GetRootNode: TdiNode;
var
  Node: TdiNode;
begin
  Node := ParentNode;
  while Node <> nil do Node := Node.ParentNode;
  Result := Node;
end;

procedure TdiNode.Init;
begin

end;

function TdiNode.GetStructure(const Name: AnsiString;
  const Index: Integer): TdiNode;
var
  n: TdiNode;
  c: TdiNodeClass;
  Def : TdiDefinition;
  TypeName : AnsiString;
begin
  n:= FindNode(Name,Index);

  if n=nil then
  begin
    Def  := FDefinitions.Find(Name);

    if Def.TypeDefIndex>-1 then
    begin
      TypeName:=Terser(IntToStr(Def.TypeDefIndex)).Value;

      c:=TdiNodeClass(diClassHelper.GetClass(TypeName,
                                diClassHelper.GetVersion(TPersistentClass(Self.ClassType)) )
          );

      //c:=TdiNodeClass(Def.ClassType).GetClassType(TypeName);
      if c=nil then
        raise Exception.CreateFmt('Can not found ''%s'' type class. Please check class is registered.',[TypeName] );

      n:=TdiNodeClass( c ) .Create

    end else
    begin
      n:=TdiNodeClass( Def.ClassType ).Create;
    end;

    if StrToIntDef(Name,-1)> -1 then
      n.FName:=Def.Name
    else
      n.FName:=Name;

    n.FParentNode:=Self;
    Self.GetChildNodes.Add( n );
  end;

  Result := n;
end;

procedure TdiNode.SetStructure(const Name: AnsiString; const Index: Integer;
  Value: TPersistent);
var
  n: TdiNode;
begin  
  n:= FindNode(Name,Index);

  if n=nil then
  begin
    TdiNode(Value).FName:=Name;   
    Self.GetChildNodes.Add( TdiNode(Value) );
  end
  else if Value<>nil then
  begin
    Self.GetChildNodes.Items[ Self.GetChildNodes.IndexOf(n) ] := Value;
    if (Value is TdiNode) then
    begin
      TdiNode(Value).FName:=Name;
      TdiNode(Value).FParentNode:=Self;
    end;

  end
  else if Value=nil then
  begin
    Self.GetChildNodes.Delete( Self.GetChildNodes.IndexOf(n) );
  end;



end;

function TdiNode.GetNodeCount(const Name: AnsiString): Integer;
var
  i,nCount:Integer;
begin

  nCount:=0;

  for i:=0 to GetChildNodes.Count-1 do
  begin
    if (TdiNode(GetChildNodes[i]).Name=Name) then  Inc(nCount);
  end;

  Result:=nCount;
end;

function TdiNode.Terser(Path: AnsiString): TdiNodeData;
var
  Alpha : AnsiString;
  name,RepNo,Str:AnsiString;
  i,ParStart,ParStop:integer;
  b:boolean;
  obj:TObject;
  Def : TdiDefinition;

begin
  Result:=nil;
  Alpha:='ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz_1234567890';
  Path := StringReplace(Path, #32, '', [rfReplaceAll] );
  if Length(Path)=0 then Exit;

  b:=false;
  for i:=1 to Length(Alpha) do
    if Path[1]=Alpha[i] then b:=true;

  if not b then Delete(Path,1,1);
  name:='';

  // Find Name or Index
  b:=true;

  while b and (Length(Path)>0) do
  begin
    b:=false;
    for i:=1 to Length(Alpha) do
      if Path[1]=Alpha[i] then b:=true;

    if b then
    begin
    name:=name+Path[1];
    Delete(Path,1,1);
    end;

  end;

  // Find Rep.
  if (Pos('/',Path)=0) and (Pos('-',Path)=0) then i:=Length(Path)
  else if (Pos('/',Path)>0) and (Pos('-',Path)=0) then i:=Pos('/',Path)-1
  else if (Pos('/',Path)=0) and (Pos('-',Path)>0) then i:=Pos('-',Path)-1
  else i:={$IFDEF HAS_UNITSCOPE}System.{$ENDIF ~HAS_UNITSCOPE}Math.Min(Pos('/',Path),Pos('-',Path) )-1;

  Str:=Copy(Path,1,i);
  ParStart:=Pos('(', Str );
  ParStop:=Pos(')', Str);
  RepNo:='1';
  if  ( ParStart>0 ) and ( ParStop>0 ) then
  begin
    RepNo:= Copy( Path, ParStart+1, ParStop-ParStart-1);
    Delete(Path,ParStart,ParStop-ParStart+1);
  end;

  try
    if StrToIntDef(name,-1)> -1 then
    begin
      if Definitions.Count>=StrToInt(name) then
      begin
        Def := Definitions[ StrToInt(name)-1 ];
        name:=Def.Name;
      end;
    end;
  except
    Result:=nil;
    Exit;
  end;


  if StrToIntDef(name,-1)= -1 then
    obj:= GetStructure(name, StrToIntDef(RepNo,1)-1 )
  else
    if Definitions.Count>=StrToInt(name) then
      obj:= GetStructure(IntToStr(StrToInt(name)-1), StrToIntDef(RepNo,1)-1 );



  if (obj is TdiNodeData) then
    Result:=TdiNodeData(obj)
  else if (obj is TdiNode) then
  begin
    if (Length(Path)=0) then
    Result :=nil//Path:='1';
    else Result:=TdiNode(obj).Terser(Path);
  end;

end;


class function TdiNode.GetTypeName: AnsiString;
begin
  Result:= diClassHelper.GetTypeNameByClassName(Self.ClassName);
end;

procedure TdiNode.Assign(Source: TPersistent);

  procedure DeepCopy(Src,Dst : TdiNode; sTerser : AnsiString);
  var
     sl : TdiNodeList;
     i,c:integer;
     d:TdiNodeData;
  begin
    sl:=Src.GetChildNodes;
    for i:=0 to sl.Count-1 do
    begin

      for c:=1 to Src.GetNodeCount(sl[i].Name) do
      begin
        d:=Src.Terser('/'+sl[i].Name+'('+IntTostr(c)+')');
        if d=nil then DeepCopy(sl[i],Dst,sTerser+'/'+sl[i].Name+'('+IntTostr(c)+')')
        else Dst.Terser(sTerser+'/'+sl[i].Name+'('+IntTostr(c)+')').Value:=d.Value;
      end;
    end;
  end;

begin

  if not Source.InheritsFrom(TdiNode) then raise Exception.Create('Invalid source class.');

  if Self.ClassNameIs(Source.ClassName) then
  begin
      DeepCopy(TdiNode(Source),Self,'');
  end
  else
     inherited Assign(Source) ;


end;

{ TdiNodeData }

function TdiNodeData.GetAsBase64: AnsiString;
begin
  Result:=DecodeString(FValue);
end;

function TdiNodeData.GetAsString: AnsiString;
var
  tmp:AnsiString;
begin
  tmp:=FValue;

  tmp:=StringReplace(tmp,'\E\',GetEscapeCharacter,[rfReplaceAll]);
  tmp:=StringReplace(tmp,'\F\',GetFieldSeparator,[rfReplaceAll]);
  tmp:=StringReplace(tmp,'\R\',GetRepetitionSeparator,[rfReplaceAll]);
  tmp:=StringReplace(tmp,'\S\',GetComponentSeparator,[rfReplaceAll]);
  tmp:=StringReplace(tmp,'\T\',GetSubcomponentSeparator,[rfReplaceAll]);
  tmp:=StringReplace(tmp,'\F\',GetEscapeCharacter,[rfReplaceAll]);
  //\E\ 	Escape character converted to escape character (e.g., ‘\’)
  //\F\ 	Field separator converted to field separator character (e.g., ‘|’)
  //\R\ 	Repetition separator converted to repetition separator character (e.g., ‘~’)
  //\S\ 	Component separator converted to component separator character (e.g., ‘^’)
  //\T\ 	Subcomponent separator converted to subcomponent separator character (e.g., ‘&’)
  //\Xdd…\ 	Hexadecimal data (dd must be hexadecimal characters) converted to the characters identified by each pair of digits

  Result:=tmp;
end;

function TdiNodeData.GetComponentSeparator: AnsiString;
var
  m: TdiMessage;
begin
  m:=GetMessage;
  if Assigned(m) then
    Result:= m.ComponentSeparator
  else
    Result:='^';
end;

function TdiNodeData.GetEscapeCharacter: AnsiChar;
var
  m: TdiMessage;
begin
  m:=GetMessage;
  if Assigned(m) then
    Result:= m.EscapeCharacter
  else
    Result:='\';
end;

function TdiNodeData.GetFieldSeparator: AnsiString;
var
  m: TdiMessage;
begin
  m:=GetMessage;
  if Assigned(m) then
    Result:= m.FieldSeparator
  else
    Result:='|';
end;

function TdiNodeData.GetMessage: TdiMessage;
begin
  Result:= nil;
  if GetRootNode is TdiMessage then
  Result:= TdiMessage(GetRootNode);
end;

function TdiNodeData.GetRepetitionSeparator: AnsiString;
var
  m: TdiMessage;
begin
  m:=GetMessage;
  if Assigned(m) then
    Result:= m.RepetitionSeparator
  else
    Result:='~';
end;
function TdiNodeData.GetSegmentSeparator: AnsiString;
var
  m: TdiMessage;
begin
  m:=GetMessage;
  if Assigned(m) then
    Result:= m.SegmentSeparator
  else
    Result:=#13;
end;

function TdiNodeData.GetSubcomponentSeparator: AnsiString;
var
  m: TdiMessage;
begin
  m:=GetMessage;
  if Assigned(m) then
    Result:= m.SubcomponentSeparator
  else
    Result:='&';
end;

procedure TdiNodeData.SetAsBase64(const Value: AnsiString);
begin
  FValue:=EncodeString(Value);
end;

procedure TdiNodeData.SetAsString(const Value: AnsiString);
begin
  FValue:=Value;

  FValue:=StringReplace(FValue,GetEscapeCharacter,'\E\',[rfReplaceAll]);
  FValue:=StringReplace(FValue,GetFieldSeparator,'\F\',[rfReplaceAll]);
  FValue:=StringReplace(FValue,GetRepetitionSeparator,'\R\',[rfReplaceAll]);
  FValue:=StringReplace(FValue,GetComponentSeparator,'\S\',[rfReplaceAll]);
  FValue:=StringReplace(FValue,GetSubcomponentSeparator,'\T\',[rfReplaceAll]);

end;

{ TdiSegment }

procedure TdiSegment.Parse(MsgStr: AnsiString; mi: TdiMessageInfo);
var
  slField,slRepetition,slComponent,slSubComponent : TStringList;
  iField,iRepetition,iComponent,iSubComponent : Integer;
  sField,sRepetition,sComponent,sSubComponent : AnsiString;
  sTerser,SegmentName : AnsiString;
  DelimChars: AnsiString;
  data : TdiNodeData;
  obj : TdiNode;
   //function ExistsSepChar(Str : AnsiString) : AnsiString;
begin
  slField:=TStringList.Create;
  slRepetition:=TStringList.Create;
  slComponent:=TStringList.Create;
  slSubComponent:=TStringList.Create;

  sTerser:='';


  ParseStr(MsgStr,mi.FieldSeparator,mi.EncodingCharacters[3],slField);

  SegmentName:=slField[0];
  if SegmentName='MSH' then
  begin
    slField.Insert(1,mi.FieldSeparator);
    slField[2]:=  ' ';//&^\ ortalýðý karýþtýrmasýn
  end;


  for iField :=1  to slField.Count-1 do
  begin
    sField:=slField[iField];
    slRepetition.Clear;

    sTerser:=IntToStr(iField);
    ParseStr(sField, mi.EncodingCharacters[2],mi.EncodingCharacters[3],slRepetition);

    for iRepetition := 0 to slRepetition.Count-1 do
    begin
      sRepetition:=slRepetition[iRepetition];
      slComponent.Clear;

      sTerser:=IntToStr(iField)+'('+IntToStr(iRepetition+1)+')';
      data := Terser(sTerser);

      if Assigned(data) then
        if data.Definitions.Count=0 then
        begin
          data.Value:=sRepetition;
          Continue;
        end;

      ParseStr(sRepetition,mi.EncodingCharacters[1],mi.EncodingCharacters[3],slComponent);

      for iComponent :=0  to slComponent.Count-1 do
      begin
        sComponent := slComponent[iComponent];
        slSubComponent.Clear;

        sTerser:=IntToStr(iField)+'('+IntToStr(iRepetition+1)+')'+'-'+IntToStr(iComponent+1);

        data := Terser(sTerser);

        if Assigned(data) then
          if data.Definitions.Count=0 then
          begin
            data.Value:=sComponent;
            Continue;
          end;

        ParseStr(sComponent,mi.EncodingCharacters[4],mi.EncodingCharacters[3],slSubComponent);

        for iSubComponent := 0 to slSubComponent.Count-1 do
        begin
          sSubComponent:=slSubComponent[iSubComponent];
          sTerser:=IntToStr(iField)+'('+IntToStr(iRepetition+1)+')'+'-'+IntToStr(iComponent+1)+'-'+IntToStr(iSubComponent+1);
          if (Length(sSubComponent)>0) then
          begin
            data := Terser(sTerser);
            if Assigned(data) then data.Value:=sSubComponent;
          end;
        end;

      end;

    end;

  end;

  slField.Free;
  slRepetition.Free;
  slComponent.Free;
  slSubComponent.Free;

end;

{ TdiSegmentGroup }

function TdiSegmentGroup.Find(SegmentName: AnsiString;
  RepCount: Integer): TdiSegment;
begin

end;

function TdiSegmentGroup.GetSegmentCount(SegmentName: AnsiString): Integer;
begin

end;

function TdiSegmentGroup.GetSegmentList(
  SegmentName: AnsiString): TdiSegmentList;
begin

end;

procedure TdiSegmentGroup.Locate(var Segments: TStringList;
  var SegmentIndex: Integer; mi: TdiMessageInfo);
var
  i:integer;
  Def : TdiDefinition;
  DefClass : TdiNodeClass;
  //L:TdiList;
  g:TdiSegmentGroup;
  n:TdiSegment;
  Max:Integer;
  OldSegmentIndex:Integer;
  TypeName: AnsiString;
begin

  for i:= 0 to Self.Definitions.Count-1 do
  begin
    if Segments.Count=SegmentIndex then Break;
    Def := Self.Definitions[i];
    DefClass:= TdiNodeClass(Def.ClassType);

      if (DefClass.InheritsFrom(TdiSegmentGroup))   then //{( Length(DefClass.GetTypeName)>3 )}
      begin

        repeat
          if ((Def.Max=1) and (GetNodeCount(Def.Name)=1)) then Break;
          g:=TdiSegmentGroup( GetStructure(Def.Name,GetNodeCount(Def.Name)) );
          OldSegmentIndex:=SegmentIndex;
          g.Locate(Segments,SegmentIndex,mi);
        until (OldSegmentIndex=SegmentIndex);

        if (OldSegmentIndex=SegmentIndex) then
        begin

         Self.GetChildNodes.Delete( GetChildNodes.IndexOf(g) );
         //FreeAndNil(n);
        end;


      end else
      begin
        Max:=0;        
        while
          ((Def.Max>Max) or (Def.Max=-1) or ((Def.Max=0) and (Max=0) ))
          //and
          //(GetNodeCount(Def.Name)>SegmentIndex)
          and
          (DefClass.GetTypeName {Def.Name} = Copy(Segments[ SegmentIndex],1,3))  do
        begin
          n:=TdiSegment( GetStructure(Def.Name,Max) );
          n.Parse(Segments[ SegmentIndex],mi);          
          Inc(SegmentIndex);
          Inc(Max);          
          if Segments.Count=SegmentIndex then Break;
        end;

      end;

  end;

end;

{ TdiMessage }

function TdiMessage.BuildER7: AnsiString;
var
  returnstr: AnsiString;

  function BuildSegment(Segment : TdiSegment): AnsiString;
  var
    iFld,iCmp,iSubCmp :integer;
    FieldNode,ComponentNode,SubComponent : TdiNode;
    iFldCount,iCmpCount,iSubCmpCount,i,
    iFldDef,iCmpDef,iSubCmpDef : Integer;
    l : TdiNodeList;
    SegDef,FldDef,CmpDef:TdiDefinition;
  begin

    Result:=Segment.GetTypeName{ Name}+FieldSeparator;

    i:=0;
    if Segment.Name='MSH' then
    begin
      Result:=Result + ComponentSeparator + RepetitionSeparator + EscapeCharacter + SubcomponentSeparator + FieldSeparator; i:=2;
    end;
    
    for iFldDef := i to Segment.Definitions.Count-1 do
    begin
      SegDef:=Segment.Definitions[iFldDef];
      iFldCount:=Segment.GetNodeCount(SegDef.Name);

      for iFld := 0 to iFldCount-1 do
      begin

        FieldNode:=Segment.GetStructure(SegDef.Name,iFld);

        if (FieldNode is TdiNodeData) then
        begin
          Result:=Result+TdiNodeData( FieldNode ).Value;
          
        end else
        begin

          // Component
          for iCmpDef := 0 to FieldNode.Definitions.Count-1 do
          begin

            FldDef:=FieldNode.Definitions[iCmpDef];
            iCmpCount:=FieldNode.GetNodeCount(FldDef.Name);

            for iCmp := 0 to iCmpCount-1 do
            begin

              ComponentNode:=FieldNode.GetStructure(FldDef.Name,iCmp);

              if (ComponentNode is TdiNodeData) then
              begin
                Result:=Result+TdiNodeData( ComponentNode ).Value {+ ComponentSeparator};
              end else
              begin

                //Subcomponent
                for iSubCmpDef := 0 to ComponentNode.Definitions.Count-1 do
                begin
                  CmpDef:=ComponentNode.Definitions[iSubCmpDef];
                  iSubCmpCount:=ComponentNode.GetNodeCount(CmpDef.Name);

                  for iSubCmp := 0 to iSubCmpCount-1 do
                  begin
                    SubComponent:=ComponentNode.GetStructure(CmpDef.Name,iSubCmp);
                    if (SubComponent is TdiNodeData) then
                    begin
                      Result:=Result+TdiNodeData( SubComponent ).Value;
                    end;
                  end;
                  Result:=Result + SubComponentSeparator;
                end;
                Result:=diThaiUtil.TrimRight(Result,SubComponentSeparator);

              end;

            end;            
            Result:=Result + ComponentSeparator;
          end; // for l3


        end; // else (FieldNode is TdiNodeData)

        if FTrimBlankSeparators then
          Result:=diThaiUtil.TrimRight(Result,ComponentSeparator);

        if (iFldCount>0) and (iFldCount-iFld>1) then Result:=Result + RepetitionSeparator;
      end; // for l2


      if FTrimBlankSeparators then
        Result:=diThaiUtil.TrimRight(Result,RepetitionSeparator);

      Result:=Result+FieldSeparator;

    end;

    if FTrimBlankSeparators then
      Result := diThaiUtil.TrimRight(Result,FieldSeparator);
  end;


  function BuildSegmentGroup(Group:TdiSegmentGroup):AnsiString;
  var
    i:integer;
    n : TdiNode;
    l : TdiNodeList;
  begin

    l:= Group.GetChildNodes;
    for I := 0 to l.Count-1 do
    begin
      n:=l[i];
      if (n is TdiSegmentGroup) then ReturnStr := ReturnStr + BuildSegmentGroup( TdiSegmentGroup(n) )
      else if (n is TdiSegment) then ReturnStr := ReturnStr + BuildSegment( TdiSegment(n) )+SegmentSeparator;
    end;

  end;


begin
  Result:='';
  ReturnStr:='';
  BuildSegmentGroup(Self);
  Result:=StrToEscapedHex(ReturnStr);

end;

function TdiMessage.BuildXML: AnsiString;
var
  Level: integer;
  BuildResult:AnsiString;

  function Build(Node,Parent:TdiNode):AnsiString;
  var
    iDefCount,iDef,iCount, i,j:integer;
    Def : TdiDefinition;
    n:TdiNode;
  begin
    Result:='';
    Inc(Level);

    for iDef:=0 to Node.Definitions.Count -1 do
    begin
      Def:=Node.Definitions[iDef];
      iCount:=Node.GetNodeCount(Def.Name);

      for I := 0 to iCount-1 do
      begin
        n:=Node.GetStructure(Def.Name,i);

		if (n is TdiSegmentGroup) then
        begin
          BuildResult:=Build( n, Node );
          if FTrimBlankSeparators and (Length(BuildResult)=0) then Continue;
          Result:=Result+StringOfChar(#9,Level)+'<'+Self.GetTypeName+'.'+n.GetTypeName+'>'#13#10;
          Result:=Result+BuildResult;
          Result:=Result+StringOfChar(#9,Level)+'</'+Self.GetTypeName+'.'+n.GetTypeName+'>'#13#10;
        end
        else if (n is TdiSegment) then
        begin
          //Segment
          BuildResult:=Build( n, Node );
          if FTrimBlankSeparators and (Length(BuildResult)=0) then Continue;
          Result:=Result+StringOfChar(#9,Level)+'<'+n.GetTypeName+'>'#13#10;
          Result:=Result+BuildResult;
          Result:=Result+StringOfChar(#9,Level)+'</'+n.GetTypeName+'>'#13#10;
        end
        else if (n is TdiNode) then
        begin

          if n.GetChildNodes.Count=0 then
          begin
            if Length(TdiNodeData(n).Value)=0 then Continue;
            Result:=Result+StringOfChar(#9,Level)+'<'+Node.GetTypeName+'.'+IntToStr(iDef+1)+'>';
            {$IFDEF XML_SUPPORT}
            Result:=Result+StringToHtml(TdiNodeData(n).Value);
            {$ENDIF}
            Result:=Result+'</'+Node.GetTypeName+'.'+IntToStr(iDef+1)+'>'+#13#10;
          end else
          begin

            BuildResult:=Build( n,Node );
            if FTrimBlankSeparators and (Length(BuildResult)=0) then Continue;
            Result:=Result+StringOfChar(#9,Level)+'<'+Node.GetTypeName+'.'+IntToStr(iDef+1)+'>'#13#10;
            //Result:=Result+'<'+TdiList(L.Items[j]).Name+'>'#13#10;
            Result:=Result+BuildResult;
            //Result:=Result+'</'+TdiList(L.Items[j]).Name+'>'#13#10;
            Result:=Result+StringOfChar(#9,Level)+'</'+Node.GetTypeName+'.'+IntToStr(iDef+1)+'>'+#13#10;
          end;
        end;


      end;
    end;

    Dec(Level);

  end;

begin

  Level:=0;
  {$IFDEF TRIAL}
    _DC0587;
  {$ENDIF}
  {$IFDEF XML_SUPPORT}
  Terser('MSH-2').Value:=ComponentSeparator + RepetitionSeparator + EscapeCharacter + SubcomponentSeparator;
  Result:='<'+Self.GetTypeName+' xmlns="urn:hl7-org:v2xml">'#13#10;
  Result:=Result+Build( Self,nil);
  Result:=Result+'</'+Self.GetTypeName+'>';
  {$ELSE}
	  raise Exception.Create('This edition not support xml operations.');
  {$ENDIF}

end;

procedure TdiMessage.ClearSegments;
var
  childs: TdiNodeList;
begin
  childs :=GetChildNodes;
  childs.Clear;
end;


constructor TdiMessage.Create;
begin
  inherited;
  FSegmentSeparator := #13;
  FFieldSeparator := '|';
  FRepetitionSeparator := '~';
  FEscapeCharacter := '\';
  FComponentSeparator := '^';
  FSubcomponentSeparator := '&';
  FTrimBlankSeparators := True;  
end;

destructor TdiMessage.Destroy;
begin

  inherited;
end;

function TdiMessage.InitMsg: AnsiString;
begin
  Result := Format('MSH|^~\&|||||%s||%s^%s||P|%s',[FormatDateTime('yyyymmddhhssnn',now),MessageType,TriggerEvent,HL7Version]);
end;

procedure TdiMessage.LoadFromFile(const FileName: AnsiString;
  FileType: TdiFileType);
var
  fs:TFileStream;
begin
  fs:=TFileStream.Create(FileName,fmOpenRead or fmShareDenyWrite);
  try
    LoadFromStream(fs,FileType);
  finally
    fs.Free;
  end;
end;

procedure TdiMessage.LoadFromStream(const Stream: TStream;
  FileType: TdiFileType);
var
  fs : TFileStream;
  UtfStr,MsgStr : AnsiString;
  i:integer;
  xml:boolean;
begin

    SetLength(UtfStr, Stream.Size);
    Stream.Seek(0, soFromBeginning);
    Stream.Read(Pointer(UtfStr)^, Stream.Size);
    {$IFDEF COMPILER6_UP}
	      MsgStr:=Utf8ToAnsi(UtfStr);
        if (Length(UtfStr)>0) and (Length(MsgStr)=0) then MsgStr:=UtfStr;
	  {$ELSE}
	      MsgStr:=UtfStr;
    {$ENDIF}

    if FileType=ftAuto then
    begin
      xml:=false;
      for i:=1 to 4 do if MsgStr[i]='<' then xml:=true;
      if xml then FileType:=ftXML else FileType := ftER7;
    end;

    if FileType=ftER7 then
      AsString:=MsgStr
    else
    begin
     {$IFDEF XML_SUPPORT}
      Stream.Seek(0, soFromBeginning);
      XMLtoER7(Stream);
     {$ELSE}
     	raise Exception.Create('This edition not support xml operations.');
     {$ENDIF}


    end; //FileType


end;


procedure TdiMessage.ParseHL7(Str: AnsiString);
var
  mi: TdiMessageInfo;
  Version,SegmentName,sSegmentStr : AnsiString;
  slSegment : TStringList;
  nSegment,SegmentIndex :integer;
  segment : TdiSegment;
begin

  {$IFDEF TRIAL}
    _DC0587;
  {$ENDIF}
  try
  
  ClearSegments;
  slSegment:=TStringList.Create;
  
  Str:=EscapedHexToStr(Str);
  Str:=StringReplace(Str,#13#10,#13,[rfReplaceAll]);
  Str:=StringReplace(Str,#10,#13,[rfReplaceAll]);



  mi := GetMessageInfo(Str);


  SegmentSeparator := #13;
  FieldSeparator := mi.FieldSeparator;
  ComponentSeparator := mi.EncodingCharacters[1];
  RepetitionSeparator := mi.EncodingCharacters[2];
  EscapeCharacter := mi.EncodingCharacters[3];
  SubcomponentSeparator := mi.EncodingCharacters[4];
  version := StringReplace(mi.Version,'.','',[rfReplaceAll]);

  

  ParseStr(Str,SegmentSeparator,EscapeCharacter,slSegment);

  SegmentIndex:=0;
  Locate(slSegment,SegmentIndex,mi);


  finally
  slSegment.Free;
  end;


end;

{$IFDEF XML_SUPPORT}
procedure TdiMessage.ParseXML(Str: AnsiString);
var
  ms : TMemoryStream;
begin
  try
    ms:=TMemoryStream.Create;
    ms.Write(Str[1],Length(Str));
    ms.Position:=0;
    XMLtoER7(ms);
  finally
    FreeAndNil(ms);
  end;
end;


procedure TdiMessage.XMLtoER7(Stream: TStream);
var
  Xml: TdiXmlDocument;
  MsgNode,MSHNode:TdiXMLNode;
  ER7Node:TdiNode;
  slSegmentList: TStringList;

  {------------------------------------------------------------------}

  procedure XML2ER7(Parent:TdiXmlNode;var ER7Node:TdiNode);
  var
    DefIndex,FromIndex,i,dotpos,RepCount:integer;
    st:TdiNodeData;
    OldNodeName,nodename,afterdot,beforedot:AnsiString;
    ls : TdiNode;
    o : TObject;
    XMLNode: TdiXmlNode;
    Def : TdiDefinition;
    DefClass : TdiNodeClass;
  begin
    RepCount:=0;
    oldnodename:='';
    FromIndex:=0;
    DefIndex:=0;

    for i:=0 to Parent.ChildNodes.Count-1 do
    begin
      XMLNode:=Parent.ChildNodes[i];
      nodename:=XMLNode.NodeName;

      if oldnodename<>nodename then
        RepCount:=0
      else
      begin
        Inc(RepCount);
        DefIndex:=0;
      end;

      oldnodename:=NodeName;

      dotpos:=Pos('.',XMLNode.NodeName);
      afterdot:=XMLNode.NodeName;
      beforedot:='';

      if dotpos>0 then
      begin
        afterdot:=Copy(XMLNode.NodeName, 1, dotpos-1);
        beforedot:=Copy(XMLNode.NodeName, dotpos+1, Length(XMLNode.NodeName));
      end;

      if dotpos=0 then
      begin
         repeat
            Def:=ER7Node.Definitions[DefIndex];
            DefClass:=TdiNodeClass(Def.ClassType);
            Inc(DefIndex);
         until DefClass.GetTypeName=afterdot;

        o:=ER7Node.GetStructure(Def.Name,RepCount{,FromIndex});
        ls:=TdiNode(o);

      end else
      begin

        //ORU_R01.PATIENT_RESULT
        if StrToIntDef(beforedot,-1)=-1 then
        begin
          repeat
            Def:=ER7Node.Definitions[DefIndex];
            DefClass:=TdiNodeClass(Def.ClassType);
            Inc(DefIndex);
          until DefClass.GetTypeName=beforedot;

          o:=ER7Node.GetStructure(Def.Name,RepCount{,FromIndex});
        end
        else
        begin

          repeat
            Def:=ER7Node.Definitions[DefIndex];
            DefClass:=TdiNodeClass(Def.ClassType);
            Inc(DefIndex);
          until DefIndex = (StrToInt(beforedot));

          o:=ER7Node.GetStructure(Def.Name,RepCount{,FromIndex});
        end;

      end;


      if (o is TdiNodeData) then
      begin
        st:=TdiNodeData(o);
        if Assigned(st) then st.Value:=XMLNode.Text;
      end
      else if  (o is TdiNode) then
      begin
        XML2ER7(XMLNode,TdiNode(o));
      end
      else if not Assigned(o) then
      begin        
        XML2ER7(XMLNode,ER7Node);
      end;

    end;

  end;


begin
  try
    Xml:=TdiXmlDocument.Create;
    XML.LoadFromStream(Stream);

    ClearSegments;
    if Assigned(XML.Root) then
      if XML.Root.ChildNodes.Count>0 then
        MsgNode := XML.Root.ChildNodes[0];

    if not Assigned(MsgNode) then
      raise Exception.Create('Message node not found.');

    if Assigned(MsgNode) then
    begin
      if (MsgNode.ChildNodes.Count=0) then
        raise Exception.Create('Segments not found.');


      MSHNode:=MsgNode.ChildNodes[0];

      if (MSHNode.NodeName<>'MSH') then
        raise Exception.Create('MSH Segment not found. Invalid format.');

      if (MSHNode.ChildNodes.Count>2) then
      begin
        // |
        FieldSeparator:= MSHNode.Find('MSH.1').Text[1];
        // ^~\&
        if Length(MSHNode.Find('MSH.2').Text)<>4 then Raise Exception.Create('MSH.2 Separator Length Error.');
        ComponentSeparator:= MSHNode.Find('MSH.2').Text[1];
        RepetitionSeparator:=MSHNode.Find('MSH.2').Text[2];
        EscapeCharacter:=AnsiChar(MSHNode.Find('MSH.2').Text[3]);
        SubcomponentSeparator:= MSHNode.Find('MSH.2').Text[4];

      end;

    end;
    //  XML 2 ER7
    ER7Node:=Self;
    XML2ER7(MsgNode,ER7Node);

  finally
    FreeAndNil(Xml);
  end;
end;
{$ENDIF}

procedure TdiMessage.SaveToFile(const FileName: AnsiString;
  FileType: TdiFileType);
begin

end;

procedure TdiMessage.SaveToStream(const Stream: TStream;
  FileType: TdiFileType);
begin

end;

procedure diRegisterClass(C:TPersistentClass; TypeName: AnsiString; Version: AnsiString);
begin
  diClassHelper.Add(C, TypeName, Version);
end;

procedure diUnRegisterClass(C:TPersistentClass);
begin
  diClassHelper.Delete(C);
end;


initialization
  diClassHelper:=TdiClassHelper.Create;
finalization
  diClassHelper.Free;

end.
