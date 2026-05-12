unit UExtrato2;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, DB, ZAbstractRODataset, ZAbstractDataset,
  ZDataset, StdCtrls, DBCtrls,dateUtils, ExtCtrls, Buttons, Menus, ComCtrls;

type
  Textrato2 = class(TForm)
    qr: TZQuery;
    DataSource1: TDataSource;
    qr2: TZQuery;
    Timer1: TTimer;
    MainMenu1: TMainMenu;
    Fecha1: TMenuItem;
    DBGrid1: TDBGrid;
    dt1: TDateTimePicker;
    Label10: TLabel;
    Label11: TLabel;
    dt2: TDateTimePicker;
    BitBtn2: TBitBtn;
    qrCombo: TZQuery;
    qr3: TZQuery;
    OpenDialog1: TOpenDialog;
    Edit1: TEdit;
    rbBradesco: TRadioButton;
    rbItau: TRadioButton;
    Button3: TButton;
    Button4: TButton;
    ProgressBar1: TProgressBar;
    cbCat: TComboBox;
    Button1: TButton;
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure Fecha1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
        id_usuario,data:string;
  end;

var
  extrato2: Textrato2;

implementation

uses Biblioteca, Udm, Math, uRelConsFuncionario2;

{$R *.dfm}

procedure Textrato2.DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
  DataCol: Integer; Column: TColumn; State: TGridDrawState);
   const IsChecked : array[Boolean] of Integer =
       (DFCS_BUTTONCHECK, DFCS_BUTTONCHECK or DFCS_CHECKED);

 var
  R: TRect;
  Check: integer;
begin
  inherited;
  if Assigned(qr.FindField('sel')) and (Column.Index = 0) then begin
    if (qr.FieldByName('sel').Value = 1) then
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

procedure Textrato2.DBGrid1DblClick(Sender: TObject);
begin
  if not Assigned(qr.FindField('sel')) then
    ModalResult := mrOk
  else begin
    qr.Edit;
    qr.FieldByName('sel').AsInteger := IfThen(qr.FieldByName('sel').asinteger = 1, 0, 1);
    qr.Post;
  end;
end;

procedure Textrato2.Fecha1Click(Sender: TObject);
begin
  Close;
end;

procedure Textrato2.BitBtn2Click(Sender: TObject);
begin
    with qr do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select * from extrato');
      Open;
    end;
end;

procedure Textrato2.FormShow(Sender: TObject);
begin
  id_usuario:='1';
  data:=DateToStr(now);
  msql(qr,'select * from extrato',0,1);
  dt1.Date:=StartOfTheMonth(Date);
  dt2.Date:=UltimoDiaMes(now);
  BitBtn2.Click;
end;

procedure Textrato2.Button3Click(Sender: TObject);
begin
  if OpenDialog1.Execute then
  begin
    Edit1.Text:=OpenDialog1.FileName;
  end;
end;

procedure Textrato2.Button4Click(Sender: TObject);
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
         SQL.Add('''C'',''A'','''+cbCat.text+''')');
      end
      else
      begin
         SQL.Add('''0'',');
         SQL.Add(''''+Tiravirgula(FloatToStr(vl))+''',');
         SQL.Add('''D'',''A'','''+cbCat.text+''')');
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
  msql(qr,'select * from extrato where an=''A''',0,1);
  z:

end;

procedure Textrato2.Button1Click(Sender: TObject);
var
  txt:TextFile;
  quebra:TStringList;
  x:integer;
  arq,dtMov,conta:String; vl:real;
  label z;
begin
  quebra:=TStringList.Create;
  AssignFile(txt,Edit1.Text);
  reset(txt);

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
    ExtractStrings([' '],[],pchar(arq),quebra);
    ShowMessage(quebra.Strings[0]);
  end;
  ProgressBar1.Position:=ProgressBar1.Position+1;
  CloseFile(txt);
  ProgressBar1.Position:=0;
  quebra.Free;

end;

end.
