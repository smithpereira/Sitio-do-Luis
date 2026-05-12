unit Biblioteca;

interface

uses Sysutils,comctrls,classes,ibquery, forms,stdctrls,extctrls,shellAPI,ZAbstractRODataset, ZAbstractDataset,DateUtils,
  ZDataset,WinInet, // para verificação de conexão
IdMessage, IdSMTP, // componemtes envio de email
IdBaseComponent, Types,Graphics,Grids,DBGrids,IdComponent, IdIOHandler, IdIOHandlerSocket,MaskUtils , IdSSLOpenSSL; // componentes SSL


procedure msql(m:TZQuery;t:string;c,d:integer);
function Tiravirgula(sTexto:string):String;
//function convdata(dt: string):string;
function convdt(dt: string):string;
function convdtExt(dt: string):string;
function cpf(num: string): boolean;
function CGC(num: string): boolean;
function UltimoDiaMes(Mdt: TDateTime) : TDateTime;
function traduz(txt:string):string;
function FormatSecsToHMS(Secs: LongInt): string;
Function Identifica(origem,destino: string):string;
Function Identifica1 (origem,destino: string):string;
Function Juros (base,Juros,dias :String) :string;
Function Multa (base,multa,dias :String) :String;
procedure consultarDespesa(m:TZQuery; dtInicial: string; dtFinal:string);
procedure consultarDespesaCaixa(m:TZQuery; dtInicial: string; dtFinal:string; caixa:string);
procedure consultarPorData(qr:TZQuery; dtInicial: string; tabela: string);
function  ColocaTextoEsq(Texto: string; Qtd: integer; Ch: Char): string;
function ReturnFirstDayofMonth: TDateTime;
function  formataVl(Texto: string): string;
function  fValor(Texto: string): string;
function CheckEmptyText(
const EditMask: TEditMask ;const Text:String):Boolean;
function FormatarDecimal(Valor: string): string;
Function FormatarBanco(Valor:String; Quant:Integer):String;
function Mascara(Texto: String): String;
function RemoveAcento(Str: string): string;
procedure inserirControleEstoque(m:TZQuery;caixa:string;dataCadastro:string;descricao:string;produto:string;
creditoQtd:string;debitoQtd:string; creditoPeso:string;debitoPeso:string;cd:string;idUsuario:string;ativo:string;obs:string;idTransf:integer;cv:string);


Function colocamascara(num: String; tipo: Integer): string;
function tiramascara(num: String; tipo: Integer): string;
var empresa,usuario,origem:string;
procedure inserirGeral(m:TZQuery;mov:string;idCaixa:integer;idOrigem:integer;idCategoria:integer;dataCadastro:string;
saldoAnterior:string;receitas:string;despesas:string);
procedure inserirLogUsuario(m:TZQuery;idcaixa:integer;idUsuario:integer;dataCadastro:string;origem:string;acao:string);
function SegundosToTime( Segundos : Cardinal ) : String;
procedure AutoSizeDBGrid(const xDBGrid: TDBGrid);
function RemoveChar(STR: string;CHR: char): string;
function convdataZe(dt: string):string;
function ZeroLeft(vZero: string; vQtd: integer): string;
function AnoLeft(vZero: string; vQtd: integer): string;
function convdtzed(dt: string):string;
function Remove(str: string):string;
function convdtAmericana(data: string):string;
function getData(data:string):string;
function Explode(const Separator, S: string; Limit: Integer = 0): TStringDynArray;
function ConverteData(const data: string): string;
function ConverterDataFormato(const data: string): string;
function GetNomeCaixaPaiOrFilho(Nome: string; q: TZQuery): string;
procedure CarregarCaixasCombo(cb: TComboBox; q: TZQuery);
implementation

procedure CarregarCaixasCombo(cb: TComboBox; q: TZQuery);
begin
  cb.Items.Clear;
  cb.Items.Add(''); // opcional, item vazio
  q.Close;
  q.SQL.Clear;
  q.SQL.Text := 'SELECT id, nome AS nome_pai FROM caixas where ativo = 1 ORDER BY ordem ASC';
  q.Open;
  try
    while not q.Eof do
    begin
      cb.Items.Add(q.FieldByName('nome_pai').AsString);
      q.Next;
    end;
  finally
    q.Close;
  end;
end;

function GetNomeCaixaPaiOrFilho(Nome: string; q: TZQuery): string;
begin
  Result := '';
  q.Close;
  q.SQL.Clear;
  q.SQL.Text :=
    'SELECT COALESCE(p.nome, c.nome) AS nome_final ' +
    'FROM caixas c ' +
    'LEFT JOIN caixas p ON p.id = c.id_caixa_pai AND p.ativo = 1 ' +
    'WHERE c.nome = :nomeFilho AND c.ativo = 1 order by c.nome asc';
  q.ParamByName('nomeFilho').AsString := Nome;
  q.Open;
  try
    if not q.Eof then
      Result := q.FieldByName('nome_final').AsString;
  finally
    q.Close;
  end;
end;

function ConverterDataFormato(const data: string): string;
var
  ano, mes, dia: string;
begin
  // Extração dos componentes ano, mes e dia usando a função Copy
  ano := Copy(data, 1, 4);
  mes := Copy(data, 6, 2);
  dia := Copy(data, 9, 2);

  // Montagem da nova string no formato desejado
  Result := dia + '/' + mes + '/' + ano;
end;


function ConverteData(const data: string): string;
var
  dia, mes, ano: string;
begin
  // Verifica o comprimento da string de entrada
  if (Length(data) = 10) then
  begin
    // Extrai dia, mês e ano usando Copy
    dia := Copy(data, 1, 2);
    mes := Copy(data, 4, 2);
    ano := Copy(data, 7, Length(data) - 6);

    // Constrói a data no formato desejado
    Result := ano + '-' + mes + '-' + dia;
  end
  else
    raise Exception.Create('Formato de data inválido');
end;



function Explode(const Separator, S: string; Limit: Integer = 0): TStringDynArray;
var
  SepLen: Integer;
  F, P: PChar;
  ALen, Index: Integer;
begin
  SetLength(Result, 0);
  if (S = '') or (Limit < 0) then Exit;
  if Separator = '' then
  begin
    SetLength(Result, 1);
    Result[0] := S;
    Exit;
  end;
  SepLen := Length(Separator);
  ALen := Limit;
  SetLength(Result, ALen);

  Index := 0;
  P := PChar(S);
  while P^ <> #0 do
  begin
    F := P;
    P := AnsiStrPos(P, PChar(Separator));
    if (P = nil) or ((Limit > 0) and (Index = Limit - 1)) then P := StrEnd(F);
    if Index >= ALen then
    begin
      Inc(ALen, 5);
      SetLength(Result, ALen);
    end;
    SetString(Result[Index], F, P - F);
    Inc(Index);
    if P^ <> #0 then Inc(P, SepLen);
  end;
  if Index < ALen then SetLength(Result, Index);
end;
function getData(data:string):string;
var dia,mes,ano, formatar:string;
dt: TStringDynArray;
begin
ano := formatdatetime('yyyy', now());

dt := Explode('/',data);

dia:= FormatFloat('00',strtofloat(dt[1]));
mes:= FormatFloat('00',strtofloat(dt[0]));
  result := dia+'/'+mes+'/'+ano;
end;
function convdtAmericana(data: string):string;
var
formatar,dataF: string;
d1,d2,d3,d4,d5,m1,m2,m3,m4,a1,a2,a3,a4:string;
begin
  if Length(data) = 6 then
  begin
    d4:= copy(data,1,1);
    m3:= copy(data,3,1);
    a4:= copy(data,5,2);

    if ((Length(d4)=1) and (Length(m3)=1) and (Length(a4)=2)) then
    Begin
      d5:= FormatFloat('00',strtofloat(d4));
      m4:= FormatFloat('00',strtofloat(m3));
      formatar:= m4+'/'+d5+'/'+a4;
      dataF:= FormatDateTime('dd/mm/yyyy',strtodate(formatar));
    end;
  end
  else if Length(data) = 7 then
  begin
    d1:= copy(data,1,1);
    m1:= copy(data,3,2);
    a1:= copy(data,6,2);

    if ((Length(d1)=1) and (Length(m1)=2) and (Length(a1)=2)) then
    Begin
      d2:= FormatFloat('00',strtofloat(d1));
      formatar:= m1+'/'+d2+'/'+a1;
      dataF:= FormatDateTime('dd/mm/yyyy',strtodate(formatar));
    end
  end
  else if Length(data) = 8 then
  begin
    d3:= copy(data,1,2);
    m2:= copy(data,4,2);
    a3:= copy(data,7,2);

    if ((Length(d3)=2) and (Length(m2)=2) and (Length(a3)=2)) then
    begin
      formatar:= m2+'/'+d3+'/'+a3;
      dataF:= FormatDateTime('dd/mm/yyyy',strtodate(formatar));
    end;
  end;
  result:= dataF;
end;

function Remove(str: string):string;
var
   x: integer;
   st: string;
begin
st:='';
for x:=1 to length(str) do
    begin
    if (str[x] <> '-') and
       (str[x] <> '.') and
       (str[x] <> ',') and
       (str[x] <> '/') then
    st:=st + str[x];
    end;
Remove:=st;
end;
function convdtzed(dt: string):string;
begin
  result:=copy(dt,7,4)+'-'+copy(dt,1,2)+'-'+copy(dt,4,2);
end;

function AnoLeft(vZero: string; vQtd: integer): string;
var
i, vTam: integer;
vAux: string;

begin

vAux := vZero;
vTam := length( vZero );
vZero := '';
for i := 1 to vQtd - vTam do
vZero := '20' + vZero;
vAux := vZero + vAux;
result := vAux;

end;

function ZeroLeft(vZero: string; vQtd: integer): string;
var
i, vTam: integer;
vAux: string;

begin

vAux := vZero;
vTam := length( vZero );
vZero := '';
for i := 1 to vQtd - vTam do
vZero := '0' + vZero;
vAux := vZero + vAux;
result := vAux;

end;

function convdataZe(dt: string):string;
begin
  result:=copy(dt,7,2)+'-'+copy(dt,1,2)+'-'+copy(dt,4,2);
end;

function RemoveChar(STR: string;CHR: char): string;
var
	cont : integer;
begin
	Result := '';
	for cont := 1 to Length(STR) do begin
		if (STR[cont] <> CHR) then
			Result := Result + STR[cont];
	end;
end;

procedure AutoSizeDBGrid(const xDBGrid: TDBGrid);
var
  I, TotalWidht, VarWidth, QtdTotalColuna : Integer;
  xColumn : TColumn;
begin
// Largura total de todas as colunas antes de redimensionar
  TotalWidht := 0;
// Como dividir todo o espaço extra na grade
  VarWidth := 0;
// Quantas colunas devem ser auto-redimensionamento
  QtdTotalColuna := 0;

  for I := 0 to -1 + xDBGrid.Columns.Count do
  begin
    TotalWidht := TotalWidht + xDBGrid.Columns[I].Width;
    if xDBGrid.Columns[I].Field.Tag <> 0 then
      Inc(QtdTotalColuna);
  end;

// Adiciona 1px para a linha de separador de coluna
  if dgColLines in xDBGrid.Options then
    TotalWidht := TotalWidht + xDBGrid.Columns.Count;

// Adiciona a largura da coluna indicadora
  if dgIndicator in xDBGrid.Options then
    TotalWidht := TotalWidht + IndicatorWidth;

// width vale "Left"
  VarWidth :=  xDBGrid.ClientWidth - TotalWidht;


// Da mesma forma distribuir VarWidth para todas as colunas auto-resizable
  if QtdTotalColuna > 0 then
    VarWidth := varWidth div QtdTotalColuna;

  for I := 0 to -1 + xDBGrid.Columns.Count do
  begin
    xColumn := xDBGrid.Columns[I];
    if xColumn.Field.Tag <> 0 then
    begin
      xColumn.Width := xColumn.Width + VarWidth;
      if xColumn.Width < xColumn.Field.Tag then
        xColumn.Width := xColumn.Field.Tag;
    end;
  end;
end;


function SegundosToTime( Segundos : Cardinal ) : String;
var
  Seg, Min, Hora: Cardinal;
begin
  Hora := Segundos div 3600;
  Seg := Segundos mod 3600;
  Min := Seg div 60;
  Seg := Seg mod 60;

  Result := FormatFloat(',00', Hora) + ':' +
  FormatFloat('00', Min) + ':' +
  FormatFloat('00', Seg);
end;



procedure inserirLogUsuario(m:TZQuery;idcaixa:integer;idUsuario:integer;dataCadastro:string;origem:string;acao:string);
begin
  with m do
  begin
     Close;
     SQL.Clear;
     SQL.ADD('insert into logUsuario values(null,'''+IntToStr(idcaixa)+''','''+IntToStr(idUsuario)+''',');
     SQL.ADD(''''+TimeToStr(now)+''','''+dataCadastro+''','''+origem+''','''+acao+''')');
     ExecSQL;
  end;
end;

procedure inserirGeral(m:TZQuery;mov:string;idCaixa:integer;idOrigem:integer;idCategoria:integer;dataCadastro:string;
saldoAnterior:string;receitas:string;despesas:string);
begin
  with m do
  begin
     Close;
     SQL.Clear;
     SQL.ADD('insert into geral values(null,'''+convdt(dataCadastro)+''','''+mov+''','''+TimeToStr(now)+''','''+IntToStr(idCaixa)+''','''+IntToStr(idOrigem)+''','''+IntToStr(idCategoria)+''',');
     SQL.ADD(','''+saldoAnterior+''','''+receitas+''','''+despesas+''')');
     ExecSQL;
  end;
end;

Function colocamascara(num: String; tipo: Integer): string;
begin
  if tipo = 1 then
    begin
      Result := copy(num,1,3)+'.'+copy(num,4,3)+'.'+copy(num,7,3)+'-'+copy(num,10,2);  //999.999.999-99
    end;
  if tipo = 2 then
    begin
      Result := copy(num,1,2)+'/'+copy(num,3,2)+'/'+copy(num,5,4);       // 99/99/9999
    end;

  if tipo = 3 then
    begin
      Result := copy(num,1,5)+'-'+copy(num,6,3);  // 99999-999
    end;

  if tipo = 4 then
    begin
      Result := '('+copy(num,1,2)+')'+copy(num,4,4)+'-'+copy(num,8,4);  //(64) 453-8883
    end;
  if tipo = 5 then
    begin
      Result := copy(num,1,2)+'.'+copy(num,3,3)+'.'+copy(num,6,3)+'/'+copy(num,9,4)+'-'+copy(num,13,2);  //00.000.000/0000-00
    end;
end;
function tiramascara(num: String; tipo: Integer): string;
begin
  if tipo = 1 then
    begin
      Result := trim(copy(num,1,3)+copy(num,5,3)+copy(num,9,3)+copy(num,13,2));   //999.999.999-99
    end;
  if tipo = 2 then
    begin
      Result := copy(num,1,2)+copy(num,4,2)+copy(num,7,4); // 99/99/9999
    end;
  if tipo = 3 then
    begin
      Result := copy(num,1,5)+copy(num,7,3);  //99999-999
    end;
  if tipo = 4 then
    begin
      Result := copy(num,2,2)+copy(num,6,3)+copy(num,10,4);  //(64) 453-8883
    end;
  if tipo = 5 then
    begin
      Result := copy(num,1,2)+copy(num,4,3)+copy(num,8,3)+copy(num,12,4)+copy(num,17,2);  //00.000.000/0000-00
    end;
end;


procedure inserirControleEstoque(m:TZQuery;caixa:string;dataCadastro:string;descricao:string;produto:string;
creditoQtd:string;debitoQtd:string; creditoPeso:string;debitoPeso:string;cd:string;idUsuario:string;ativo:string;obs:string;idTransf:integer;cv:string);
var saldo:string;
begin
  with m do
  begin
     Close;
     SQL.Clear;
     SQL.ADD('insert into controleEstoque values(null,'''+caixa+''','''+dataCadastro+''','''+TimeToStr(now)+''','''+descricao+''','''+produto+''',');
     SQL.ADD(''''+creditoQtd+''','''+debitoQtd+''','''+creditoPeso+''','''+debitoPeso+''',');
     SQL.ADD(''''+cd+''','''+idUsuario+''','''+ativo+''','''+obs+''','''+IntToStr(idTransf)+''','''+cv+''')');
     ExecSQL;
  end;
end;


function RemoveAcento(Str: string): string;
const

  ComAcento = 'àâêôûãõáéíóúçüÀÂÊÔÛÃÕÁÉÍÓÚÇÜ';

  SemAcento = 'aaeouaoaeioucuAAEOUAOAEIOUCU';

var

   x: Integer;

begin;

  for x := 1 to Length(Str) do

  if Pos(Str[x],ComAcento) <> 0 then

    Str[x] := SemAcento[Pos(Str[x], ComAcento)];

  Result := Str;

end;

function Mascara(Texto: String): String;
var
   sAux: String;
   i, iPos: Integer;
begin
     { Deixa só com os números }
     for i := 1 to Length(Texto) do
     begin
          if not (Texto[i] in ['0'..'9']) then
             Delete(Texto,i,1);
     end;
 
     { Completar com ´0´ para deixar tamanho correto }
     sAux := StringOfChar('0',11 - Length(Texto)) + Texto;
     sAux := FormatMaskText('000.000.000,00;0',sAux);
 
     { Mostrar somente a parte relevante }
     iPos := 1;
     for i := 1 to Length(sAux) do
     begin
          if sAux[i] = ',' then
          begin
               iPos := i -1;
               Break;
          end;

          if not (sAux[i] in ['0','.']) then
          begin
               iPos := i;
               Break;
          end;
     end;
     Result := Copy(sAux,iPos,Length(sAux) );
end;

Function FormatarBanco(Valor:String; Quant:Integer):String;
begin
   case Length(Valor) of
      0:result:='';
      1:result:='0,0'+Valor;
      2:result:='0,'+Valor;
      3:result:=FormatMaskText('0,00;0', Valor);
      4:result:=FormatMaskText('00,00;0', Valor);
      5:result:=FormatMaskText('000,00;0', Valor);
      6:result:=FormatMaskText('0.000,00;0', Valor);
      7:result:=FormatMaskText('00.000,00;0', Valor);
      8:result:=FormatMaskText('000.000,00;0', Valor);
   end;
end;

function FormatarDecimal(Valor: string): string;
begin
  Result := StringReplace(Valor, '.', '', [rfReplaceAll, rfIgnoreCase]);
  Result := StringReplace(Result, ',', '.', [rfReplaceAll, rfIgnoreCase]);
end;

function CheckEmptyText(
const EditMask: TEditMask ;const Text:String):Boolean;
 
var
MaskOffset: Integer;
CType: TMaskCharType;
FMaskBlank:Char;
Mask:String;
default:boolean;
begin
default:=true;
FMaskBlank:= MaskGetMaskBlank(EditMask);
for MaskOffset := 1 to Length(Editmask) do
begin
CType := MaskGetCharType(EditMask, MaskOffset);
case CType of
mcLiteral, mcIntlLiteral: Mask:=Mask+EditMask[MaskOffset];
mcMaskOpt,mcMask:Mask:=Mask+FMaskBlank;
mcFieldSeparator:begin
if EditMask[MaskOffset+1] = '0' then
Mask:='';
Break;
default:=false;
end;
end;
end;
if default then
Mask:= FormatMaskText(EditMask,'');
result:=Text = Mask;
end;


function  fValor(Texto: string): string;
var res :real;
begin
  while Pos('.', Texto) > 0 do
    delete(Texto,Pos('.', Texto),1);

  res := strtofloat(trim(Texto));
  result := format('%n',[res]);
end;



function  formataVl(Texto: string): string;
begin
    Result:=formatfloat('R$ 0.00', StrToFloat(Texto));
end;

function ReturnFirstDayofMonth: TDateTime;
Var 
   Dia, Mes, Ano: Word; 
begin 
     DecodeDate(Date, Ano, Mes, Dia); 
     Result := Date - Dia + 1;
end;




function  ColocaTextoEsq(Texto: string; Qtd: integer; Ch: Char): string;
var
  x: integer;
begin
  if  Ch = '' then
      Ch := Chr( 32 ) { Espaço }
  {endif};

  if  Length(Texto) > Qtd then
      Result := Copy( Texto, 0, Qtd )
  else
    begin
      x := Length( Texto );
      for  Qtd := x to Qtd-1 do
      begin
        Texto := Texto + Ch;
      end;
      Result := Texto;
    end
  {endif};
end;



procedure consultarPorData(qr:TZQuery; dtInicial: string; tabela: string);
begin
  msql(qr,'select * from '+tabela+' where dataCadastro ='''+convdt(dtInicial)+'''',0,1);
end;
procedure consultarDespesa(m:TZQuery; dtInicial: string; dtFinal:string);
begin
  msql(m,'select * from despesa where dataCadastro>='''+convdt(dtInicial)+''' and dataCadastro<='''+convdt(dtFinal)+'''',0,1);
end;
procedure consultarDespesaCaixa(m:TZQuery; dtInicial: string; dtFinal:string; caixa:string);
begin
  msql(m,'select * from despesa where dataCadastro>='''+convdt(dtInicial)+''' and dataCadastro<='''+convdt(dtFinal)+''' and caixa='''+caixa+'''',0,1);
end;

function Multa;
var
  valor,c:string;
  dia,b:integer;
Begin
  valor:=base;
  dia:=strtoint(dias);
  if valor='' then multa:='0';
  if dia > 5 then
  begin
     c:=inttostr(dia);
     c:=formatfloat('00',strtofloat(c)/30);
     multa:=formatfloat('0.00',strtofloat(valor)*2/100);
     b:=strtoint(c);
     case b of
       02: multa:=formatfloat('0.00',strtofloat(multa)*2);
       03: multa:=formatfloat('0.00',strtofloat(multa)*3);
       04: multa:=formatfloat('0.00',strtofloat(multa)*4);
       05: multa:=formatfloat('0.00',strtofloat(multa)*5);
       06: multa:=formatfloat('0.00',strtofloat(multa)*6);
       07: multa:=formatfloat('0.00',strtofloat(multa)*7);
       08: multa:=formatfloat('0.00',strtofloat(multa)*8);
       09: multa:=formatfloat('0.00',strtofloat(multa)*9);
       10: multa:=formatfloat('0.00',strtofloat(multa)*10);
       11: multa:=formatfloat('0.00',strtofloat(multa)*11);
       12: multa:=formatfloat('0.00',strtofloat(multa)*12);
     end;
  end;
  result:=multa;
end;

Function Juros;
var
  valor:string;
  dia:integer;
begin
  valor:=base;
  dia:=strtoint(dias);
  if valor='' then juros:='0';
  if valor <>'' then
  begin
     if dia < 5 then juros:='0';
     if dia > 5 then
     begin
       juros:=formatfloat('0.00',strtofloat(valor)*(0.33));
       juros:=formatfloat('0.00',strtofloat(juros) * (dia) / 100);
     end;
  end;
  result:=juros;
end;

Function Identifica1;
var
  a: array[1..8] of String;
  cliente,b:string;
  conte:integer;
begin
   cliente:=copy(origem,1,2)+copy(origem,5,2)+copy(origem,9,2);
   conte:=0;
   repeat
     conte:=conte+1;
     case conte of
        1:begin
            b:=copy(cliente,1,1);
            if b='T' then a[1]:='0';
            if b='A' then a[1]:='9';
            if b='B' then a[1]:='1';
            if b='N' then a[1]:='2';
            if b='V' then a[1]:='4';
            if b='X' then a[1]:='3';
            if b='C' then a[1]:='5';
            if b='J' then a[1]:='6';
            if b='F' then a[1]:='7';
            if b='W' then a[1]:='8';
         end;
         2:begin
            b:=copy(cliente,2,1);
            if b='T' then a[2]:='0';
            if b='A' then a[2]:='9';
            if b='B' then a[2]:='1';
            if b='N' then a[2]:='2';
            if b='V' then a[2]:='4';
            if b='X' then a[2]:='3';
            if b='C' then a[2]:='5';
            if b='J' then a[2]:='6';
            if b='F' then a[2]:='7';
            if b='W' then a[2]:='8';
         end;
         3:begin
            b:=copy(cliente,3,1);
            if b='T' then a[3]:='0';
            if b='A' then a[3]:='9';
            if b='B' then a[3]:='1';
            if b='N' then a[3]:='2';
            if b='V' then a[3]:='4';
            if b='X' then a[3]:='3';
            if b='C' then a[3]:='5';
            if b='J' then a[3]:='6';
            if b='F' then a[3]:='7';
            if b='W' then a[3]:='8';
         end;
         4:begin
            b:=copy(cliente,4,1);
            if b='T' then a[4]:='0';
            if b='A' then a[4]:='9';
            if b='B' then a[4]:='1';
            if b='N' then a[4]:='2';
            if b='V' then a[4]:='4';
            if b='X' then a[4]:='3';
            if b='C' then a[4]:='5';
            if b='J' then a[4]:='6';
            if b='F' then a[4]:='7';
            if b='W' then a[4]:='8';
         end;
         5:begin
            b:=copy(cliente,5,1);
            if b='T' then a[5]:='0';
            if b='A' then a[5]:='9';
            if b='B' then a[5]:='1';
            if b='N' then a[5]:='2';
            if b='V' then a[5]:='4';
            if b='X' then a[5]:='3';
            if b='C' then a[5]:='5';
            if b='J' then a[5]:='6';
            if b='F' then a[5]:='7';
            if b='W' then a[5]:='8';
         end;
         6:begin
            b:=copy(cliente,6,1);
            if b='T' then a[6]:='0';
            if b='A' then a[6]:='9';
            if b='B' then a[6]:='1';
            if b='N' then a[6]:='2';
            if b='V' then a[6]:='4';
            if b='X' then a[6]:='3';
            if b='C' then a[6]:='5';
            if b='J' then a[6]:='6';
            if b='F' then a[6]:='7';
            if b='W' then a[6]:='8';
         end;
     end;
   until conte=6;
   destino:=a[1]+a[2]+a[3]+a[4]+a[5]+a[6];
   destino:=formatfloat('000000',999999-strtofloat(destino));
   result:=destino;
end;


Function Identifica;
var
  a: array[1..8] of String;
  c,clie:string;
  conte,b:integer;
begin
   conte:=0;
   origem:=formatfloat('000000',strtofloat(origem));
   clie:=formatfloat('000000',strtofloat('999999')-strtofloat(origem));
   repeat
      conte:=conte+1;
      case conte of
        1:begin
           b:=strtoint(copy(clie,1,1));
           case b of
             0: a[1]:='T';
             1: a[1]:='B';
             2: a[1]:='N';
             3: a[1]:='X';
             4: a[1]:='V';
             5: a[1]:='C';
             6: a[1]:='J';
             7: a[1]:='F';
             8: a[1]:='W';
             9: a[1]:='A';
           end;
        end;
        2:begin
           b:=strtoint(copy(clie,2,1));
           case b of
             0: a[2]:='T';
             1: a[2]:='B';
             2: a[2]:='N';
             3: a[2]:='X';
             4: a[2]:='V';
             5: a[2]:='C';
             6: a[2]:='J';
             7: a[2]:='F';
             8: a[2]:='W';
             9: a[2]:='A';
           end;
        end;
        3:begin
           b:=strtoint(copy(clie,3,1));
           case b of
             0: a[3]:='T';
             1: a[3]:='B';
             2: a[3]:='N';
             3: a[3]:='X';
             4: a[3]:='V';
             5: a[3]:='C';
             6: a[3]:='J';
             7: a[3]:='F';
             8: a[3]:='W';
             9: a[3]:='A';
           end;
        end;
        4:begin
           b:=strtoint(copy(clie,4,1));
           case b of
             0: a[4]:='T';
             1: a[4]:='B';
             2: a[4]:='N';
             3: a[4]:='X';
             4: a[4]:='V';
             5: a[4]:='C';
             6: a[4]:='J';
             7: a[4]:='F';
             8: a[4]:='W';
             9: a[4]:='A';
           end;
        end;
        5:begin
           b:=strtoint(copy(clie,5,1));
           case b of
             0: a[5]:='T';
             1: a[5]:='B';
             2: a[5]:='N';
             3: a[5]:='X';
             4: a[5]:='V';
             5: a[5]:='C';
             6: a[5]:='J';
             7: a[5]:='F';
             8: a[5]:='W';
             9: a[5]:='A';
          end;
        end;
        6:begin
           b:=strtoint(copy(clie,6,1));
           case b of
             0: a[6]:='T';
             1: a[6]:='B';
             2: a[6]:='N';
             3: a[6]:='X';
             4: a[6]:='V';
             5: a[6]:='C';
             6: a[6]:='J';
             7: a[6]:='F';
             8: a[6]:='W';
             9: a[6]:='A';
          end;
        end;
    end;
    until conte=6;
    c:=formatfloat('00',strtofloat(copy(clie,1,1))+strtofloat(copy(clie,2,1)));
    destino:=a[1]+a[2]+c;
    c:=formatfloat('00',strtofloat(copy(clie,3,1))+strtofloat(copy(clie,4,1)));
    destino:=destino+a[3]+a[4]+c;
    c:=formatfloat('00',strtofloat(copy(clie,5,1))+strtofloat(copy(clie,6,1)));
    destino:=destino+a[5]+a[6]+c;
    result:=destino;
end;


function FormatSecsToHMS(Secs: LongInt): string;
var
  Hrs, Min: Word;
begin
  Hrs := Secs div 3600;
  Secs := Secs mod 3600;
  Min := Secs div 60;
  Secs := Secs mod 60;
  Result := Format('%d:%d:%d', [Hrs, Min, Secs]);
end;

function Traduz(txt:string):string;
var
  i,z:integer;
  j,x,y:string;
begin
  // txt tem 43 carecteres
  z:=0;
  for I := 1 to 43 do
  begin
    z:=z+1;
    j:=copy(txt,z,1);
    case j [1] of
     'C': y:='C';
     'X': y:=':';
     'W': y:='\';
     '7': Y:='S';
     '1': y:='I';
     '8': Y:='T';
     '6': y:='E';
     'M': y:='M';
     '0': y:='A';
     '2': y:='N';
     '3': y:='F';
     '4': y:='R';
     '5': y:='O';
     'D': y:='D';
     'G': y:='G';
     'L': y:='L';
     'K': y:='.';
     'Y': y:='Y';
     'B': y:='B';
    end;
    x:=x+y;
  result:=(x);
  end;
end;

function UltimoDiaMes(Mdt: TDateTime) : TDateTime;
var
  ano,mes,dia:word;
  mDtTemp : TDateTime;
begin
  Decodedate(mDt, ano, mes, dia);
  mDtTemp := (mDt - dia) + 33;
  Decodedate(mDtTemp, ano, mes, dia);
  Result := mDtTemp - dia;
end;

procedure msql(m:TZQuery;t:string;c,d:integer);
begin
  if d=0 then
  begin
    if c=0 then
    begin
      m.Close;
      m.sql.clear;
      m.sql.add(t);
      m.ExecSQL;
    end;
    if c=1 then
    begin
      m.Close;
      m.sql.clear;
      m.sql.add(t);
    end;
    if c=2 then
    begin
      m.sql.add(t);
    end;
    if c=3 then
    begin
      m.ExecSQL;
    end;
  end
  else
  begin
    if c=0 then
    begin
      m.Close;
      m.sql.clear;
      m.sql.add(t);
      m.open;
    end;
    if c=1 then
    begin
      m.Close;
      m.sql.clear;
      m.sql.add(t);
    end;
    if c=2 then
    begin
      m.sql.add(t);
    end;
    if c=3 then
    begin
      m.open;
    end;
  end;
  m.ApplyUpdates;
end;

function Tiravirgula(sTexto:string):String;
var
  Temp_01 : string;
  Temp_03, conta: Integer;
begin
  Conta := 0;
  Temp_03 := length(sTexto);
  while conta < temp_03 do
  begin
    Conta := Conta + 1;
    Temp_01 := Copy(Stexto,conta,1);
    if Temp_01 = ',' then
    begin
      sTexto := Copy(sTexto,1,(Conta - 1))+'.'+Copy(sTexto,(Conta + 1),(Temp_03 - Conta));
    end;
  end;
  Result := sTexto;
end;

function convdata(dt: string):string;
begin
  result:=copy(dt,4,2)+'/'+copy(dt,1,2)+'/'+copy(dt,7,4);
end;
function convdt(dt: string):string;
begin
  result:=copy(dt,7,4)+'-'+copy(dt,4,2)+'-'+copy(dt,1,2);
end;
function convdtExt(dt: string):string;
begin
  result:=copy(dt,7,4)+'-'+copy(dt,4,2)+'-'+copy(dt,1,2);
end;

function cpf(num: string): boolean;
var
  n1,n2,n3,n4,n5,n6,n7,n8,n9: integer;
  d1,d2: integer;
  digitado,calculado:string;
begin
  n1:=StrToInt(num[1]);
  n2:=StrToInt(num[2]);
  n3:=StrToInt(num[3]);
  n4:=StrToInt(num[4]);
  n5:=StrToInt(num[5]);
  n6:=StrToInt(num[6]);
  n7:=StrToInt(num[7]);
  n8:=StrToInt(num[8]);
  n9:=StrToInt(num[9]);
  d1:=n9*2+n8*3+n7*4+n6*5+n5*6+n4*7+n3*8+n2*9+n1*10;
  d1:=11-(d1 mod 11);
  if d1>=10 then d1:=0;
  d2:=d1*2+n9*3+n8*4+n7*5+n6*6+n5*7+n4*8+n3*9+n2*10+n1*11;
  d2:=11-(d2 mod 11);
  if d2>=10 then d2:=0;
  calculado:=inttostr(d1)+inttostr(d2);
  digitado:=num[10]+num[11];
  if calculado=digitado then cpf:=true else cpf:=false;
end;

function CGC(num: string): boolean;
var
  n1,n2,n3,n4,n5,n6,n7,n8,n9,n10,n11,n12: integer;
  d1,d2: integer;
  digitado,calculado:string;
begin
  n1:=StrToInt(num[1]);
  n2:=StrToInt(num[2]);
  n3:=StrToInt(num[3]);
  n4:=StrToInt(num[4]);
  n5:=StrToInt(num[5]);
  n6:=StrToInt(num[6]);
  n7:=StrToInt(num[7]);
  n8:=StrToInt(num[8]);
  n9:=StrToInt(num[9]);
  n10:=StrToInt(num[10]);
  n11:=StrToInt(num[11]);
  n12:=StrToInt(num[12]);
  d1:=n12*2+n11*3+n10*4+n9*5+n8*6+n7*7+n6*8+n5*9+n4*2+n3*3+n2*4+n1*5;
  d1:=11-(d1 mod 11);
  if d1>=10 then d1:=0;
  d2:=d1*2+n12*3+n11*4+n10*5+n9*6+n8*7+n7*8+n6*9+n5*2+n4*3+n3*4+n2*5+n1*6;
  d2:=11-(d2 mod 11);
  if d2>=10 then d2:=0;
  calculado:=inttostr(d1)+inttostr(d2);
  digitado:=num[13]+num[14];
  if calculado=digitado then cgc:=true else cgc:=false;
end;





end.
