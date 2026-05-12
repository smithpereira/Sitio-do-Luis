unit UConfigCombo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, StdCtrls, ExtCtrls, DB, Grids, DBGrids,
  ZAbstractRODataset, ZAbstractDataset, ZDataset;

type
  TconfigCombo = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    txtDescr: TLabeledEdit;
    txtPCompra: TLabeledEdit;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    qrConsProd: TZQuery;
    Button1: TButton;
    DBGrid2: TDBGrid;
    txtPesq: TLabeledEdit;
    DBGrid3: TDBGrid;
    qrAcao: TZQuery;
    qrConsAcao: TZQuery;
    qrPesq: TZQuery;
    DataSource2: TDataSource;
    qrProd: TZQuery;
    DataSource3: TDataSource;
    txtId: TLabeledEdit;
    Button2: TButton;
    txtPrecoVenda: TLabeledEdit;
    procedure Fechar1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure txtPesqChange(Sender: TObject);
    procedure pdv(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  configCombo: TconfigCombo;

implementation

uses Biblioteca, Udm, Math;

{$R *.dfm}

procedure TconfigCombo.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure TconfigCombo.FormShow(Sender: TObject);
begin
  msql(qrConsProd,'select * from produto where ativo=1 and id_categoria <> ''20000'' order by descricao asc',0,1);
  while not qrConsProd.eof do
  begin
    qrConsProd.Edit;
    qrConsProd.FieldByName('sel').AsInteger := 0;
    qrConsProd.Post;
    qrConsProd.Next;
  end;
  msql(qrPesq,'select * from produto where id_categoria=20000 order by descricao',0,1);
end;

procedure TconfigCombo.DBGrid1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
 var
  R: TRect;
  Check: integer;
begin
  inherited;
  if Assigned(qrConsProd.FindField('sel')) and (Column.Index = 0) then begin
    if (qrConsProd.FieldByName('sel').Value = 1) then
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

procedure TconfigCombo.DBGrid1DblClick(Sender: TObject);
var sel:integer;
begin
  if not Assigned(qrConsProd.FindField('sel')) then
    ModalResult := mrOk
  else begin
    qrConsProd.Edit;
    qrConsProd.FieldByName('sel').AsInteger := IfThen(qrConsProd.FieldByName('sel').asinteger = 1, 0, 1);
    qrConsProd.Post;
  end;
end;

procedure TconfigCombo.Button1Click(Sender: TObject);
var idCombo:string;
begin
  if(txtDescr.Text<>'')and(txtPCompra.Text<>'')and(txtPrecoVenda.Text<>'')then
  begin
    msql(qrAcao,'select descricao from produto where  descricao='''+txtDescr.Text+'''',0,1);
    if qrAcao.RecordCount > 0 then
    begin
      ShowMessage('Produto já Existe ou Já foi excluído');
    end
    else
    begin
      msql(qrAcao,'insert into produto values(null,''20000'', '''+RemoveAcento(trim(txtDescr.Text))+''',''1'',''QTD'','''+Tiravirgula(txtPCompra.Text)+''','''+Tiravirgula(txtPrecoVenda.Text)+''',0,0)',0,0);
    end;
    with qrConsAcao do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select descricao from produto where sel=1 and ativo=1');
      Open;
    end;
    while not qrConsAcao.Eof do
    begin
      msql(qrAcao,'insert into combo_produto values(null,'''+RemoveAcento(trim(txtDescr.Text))+''','''+qrConsAcao.fieldbyname('descricao').AsString+''')',0,0);
      qrConsAcao.Next;
    end;
    msql(qrPesq,'select * from produto where id_categoria=''20000'' order by descricao',0,1);
  end
  else
  begin
    ShowMessage('Descrição e valor são obrigatórios');
  end;
end;

procedure TconfigCombo.txtPesqChange(Sender: TObject);
begin
  if txtPesq.Text<>'' then
  begin
    msql(qrPesq,'select * from produto where descricao like '''+txtPesq.Text+'%'' and id_categoria=20000 order by descricao',0,1);
  end
  else
  begin
    msql(qrPesq,'select * from produto where descricao like '''+txtPesq.Text+'%'' and id_categoria=20000 order by descricao',0,1);
  end;
end;

procedure TconfigCombo.pdv(Sender: TObject);
begin
  msql(qrProd,'select descricao from produto p left join combo_produto cp on cp.produto=p.descricao where cp.combo='''+qrPesq.fieldbyname('descricao').AsString+'''',0,1);
  txtId.Text:=qrPesq.fieldbyname('id').AsString;
end;

procedure TconfigCombo.Button2Click(Sender: TObject);
var rp:integer;
begin
  rp:=application.MessageBox('Deseja excluir o combo?','Confirmação',4);
  if rp=6 then
  begin
    if txtId.Text<>'' then
    begin
      msql(qrAcao,'delete from produto where id='''+txtId.Text+'''',0,0);
      msql(qrAcao,'delete from combo_produto where combo='''+qrPesq.fieldbyname('descricao').AsString+'''',0,0);
      txtPesq.OnChange(Self);
      txtId.Clear;
      qrProd.SQL.Clear;
    end
    else
    begin
      ShowMessage('Selecione um combo');
    end;
  end;

end;

end.
