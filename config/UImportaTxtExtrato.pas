unit UImportaTxtExtrato;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, DB, ZAbstractRODataset, ZAbstractDataset,
  ZDataset, Menus, Grids, DBGrids;

type
  TimportaTxtExtrato = class(TForm)
    OpenDialog1: TOpenDialog;
    Button3: TButton;
    Edit1: TEdit;
    ProgressBar1: TProgressBar;
    Button4: TButton;
    qr: TZQuery;
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    qrCons: TZQuery;
    DataSource1: TDataSource;
    rbItau: TRadioButton;
    rbBradesco: TRadioButton;
    cbCat: TComboBox;
    Label1: TLabel;
    DBGrid1: TDBGrid;
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Fechar1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure DBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    id_usuario,data:string;
  end;

var
  importaTxtExtrato: TimportaTxtExtrato;

implementation

uses Udm, Biblioteca, Math;

{$R *.dfm}

procedure TimportaTxtExtrato.Button3Click(Sender: TObject);
begin
  if OpenDialog1.Execute then
  begin
    Edit1.Text:=OpenDialog1.FileName;
  end;
end;

procedure TimportaTxtExtrato.Button4Click(Sender: TObject);
var
  txt:TextFile;
  quebra:TStringList;
  x:integer;
  arq,dtMov,conta:String; vl:real;
  label z;
begin
  if Edit1.Text='' then begin ShowMessage('Selecione o caminho do Arquivo'); goto z; end;
  quebra:=TStringList.Create;
  AssignFile(txt,Edit1.Text);
  reset(txt);
  ProgressBar1.Position:=0;
  ProgressBar1.Max:=filesize(txt);

  if rbItau.Checked=true then
  begin
    conta:='ITAU';
  end
  else
  if rbBradesco.Checked=true then
  begin
    conta:='BRADESCO';
  end;
  while not Eoln(txt)do
  begin
    quebra.Clear;
    Readln(txt,arq);
    ExtractStrings([';'],[],pchar(arq),quebra);
    vl:=StrToFloat(quebra.Strings[2]);
    with qr do
    begin
      Close;
      SQL.Clear;
      SQL.Add('insert into extrato values(null,''0'','''+conta+''','''+id_usuario+''',now(),');
      SQL.Add(''''+convdt(data)+''',');
      SQL.Add(''''+convdt(quebra.Strings[0])+''',');
      SQL.Add(''''+quebra.Strings[1]+''',');
      if   vl > 0 then
      begin
         SQL.Add(''''+Tiravirgula(FloatToStr(vl))+''',');
         SQL.Add('''0'',');
         SQL.Add('''C'',''ANALISE'',''1'')');
      end
      else
      begin
         SQL.Add('''0'',');
         SQL.Add(''''+Tiravirgula(FloatToStr(vl))+''',');
         SQL.Add('''D'',''ANALISE'',''1'')');
      end;

     // SQL.Add(''''+RemoveChar(quebra.Strings[5],'"')+''')');
      ExecSQL;
    end;
  end;
  ProgressBar1.Position:=ProgressBar1.Position+1;
  CloseFile(txt);
  ProgressBar1.Position:=0;
  quebra.Free;
  ShowMessage('Arquivo Importado');
  msql(qrCons,'select * from extrato where sit=''ANALISE''',0,1);
  z:
end;

procedure TimportaTxtExtrato.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure TimportaTxtExtrato.FormShow(Sender: TObject);
begin
  id_usuario:='1';
  data:=DateToStr(now);
  msql(qr,'select * from extrato',0,1);
end;

procedure TimportaTxtExtrato.DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
  DataCol: Integer; Column: TColumn; State: TGridDrawState);
   const IsChecked : array[Boolean] of Integer =
       (DFCS_BUTTONCHECK, DFCS_BUTTONCHECK or DFCS_CHECKED);
 var
  R: TRect;
  Check: integer;
begin
  inherited;
  if Assigned(qr.FindField('ativo')) and (Column.Index = 0) then begin
    if (qr.FieldByName('ativo').Value = 1) then
      Check := DFCS_BUTTONCHECK or DFCS_CHECKED
    else
      Check := DFCS_BUTTONCHECK;
    DBGrid1.Canvas.FillRect(Rect);
    R := Rect;
    InflateRect(R, -2, -2);
    DrawFrameControl(DBGrid1.Canvas.Handle, R, DFC_BUTTON, Check);
  end else
    DBGrid1.DefaultDrawColumnCell(Rect, DataCol, Column, State);
end;


procedure TimportaTxtExtrato.DBGrid1DblClick(Sender: TObject);
begin
  if not Assigned(qr.FindField('ativo')) then
    ModalResult := mrOk
  else begin
    qr.Edit;
    qr.FieldByName('ativo').AsInteger := IfThen(qr.FieldByName('ativo').asinteger = 1, 0, 1);
    qr.Post;
  end;
end;

end.
