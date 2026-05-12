unit UCkConsultaProdutos;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, DB, ZAbstractRODataset, ZAbstractDataset,
  ZDataset, StdCtrls, DBCtrls, ExtCtrls, Buttons, Menus;

type
  TCKConsProd = class(TForm)
    qr: TZQuery;
    DataSource1: TDataSource;
    Button1: TButton;
    qr2: TZQuery;
    Edit1: TEdit;
    Edit2: TEdit;
    Timer1: TTimer;
    MainMenu1: TMainMenu;
    Fecha1: TMenuItem;
    DBGrid1: TDBGrid;
    txtProduto: TLabeledEdit;
    BitBtn1: TBitBtn;
    cbCaixa: TComboBox;
    Label1: TLabel;
    Button2: TButton;
    Button3: TButton;
    qr3: TZQuery;
    QR4: TZQuery;
    qrAcao: TZQuery;
    DataSource2: TDataSource;
    DBGrid2: TDBGrid;
    Label2: TLabel;
    Label3: TLabel;
    cbCaixaC: TComboBox;
    qrC: TZQuery;
    txtProd1: TLabeledEdit;
    qrCaix: TZQuery;
    qrCaixas: TZQuery;
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure cbClick(Sender: TObject);
    procedure Fecha1Click(Sender: TObject);
    procedure txtProdutoChange(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure salvar(query: TZQuery; caixa: String);
    procedure FormShow(Sender: TObject);
    procedure DBGrid2DblClick(Sender: TObject);
    procedure cbCaixaCSelect(Sender: TObject);
    procedure txtProd1Change(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  CKConsProd: TCKConsProd;

implementation

uses Biblioteca, Udm, Math, UTransferencia, UConfig;

{$R *.dfm}

procedure TCKConsProd.DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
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

procedure TCKConsProd.DBGrid1DblClick(Sender: TObject);
var sel:integer;
begin
  if not Assigned(qr.FindField('sel')) then
    ModalResult := mrOk
  else begin
    qr.Edit;
    qr.FieldByName('sel').AsInteger := IfThen(qr.FieldByName('sel').asinteger = 1, 0, 1);
    qr.Post;

  end;

end;

procedure TCKConsProd.Button1Click(Sender: TObject);
begin
  msql(qr,'select  *  from produto where ativo=1 order by descricao asc',0,1);
  while not qr.eof do
  begin
    qr.Edit;
    qr.FieldByName('sel').AsInteger := 1;
    qr.Post;
    qr.Next;
  end;


end;

procedure TCKConsProd.BitBtn1Click(Sender: TObject);
begin
  msql(qr,'select  *  from produto where ativo=1 order by descricao asc',0,1);
  while not qr.eof do
  begin
    qr.Edit;
    qr.FieldByName('sel').AsInteger := 0;
    qr.Post;
    qr.Next;
  end;

end;


procedure TCKConsProd.cbClick(Sender: TObject);
var preco,total:string;
label x;
begin
  msql(qr,'select * from teste where preco='''+Tiravirgula(edit2.Text)+'''',0,1);

    if qr.RecordCount > 0 then
    begin
      qr.Edit;
      qr.FieldByName('ativo').AsInteger := 1;
      qr.Post;
      goto x;
    end;
    msql(qr,'select * from teste',0,1);
    total:='0';
    while not qr.Eof do
    begin
      preco:= FormatFloat('0.00',StrToFloat(qr.FieldByName('preco').AsString)) ;

      if((StrToFloat(total))< StrToFloat(Edit2.Text))then
      begin
       if((StrToFloat(total)+ StrToFloat(preco))> StrToFloat(Edit2.Text))then
       begin
         qr.Next;
       end
       else
       begin
        qr.Edit;
        qr.FieldByName('ativo').AsInteger := 1;
        qr.Post;
        total:= FormatFloat('0.00',StrToFloat(total)+StrToFloat(preco)) ;
        qr.Next;
       end;
      end;
       if((StrToFloat(total))= StrToFloat(Edit2.Text))then
      begin
        goto x;
      end;
    end;


     {msql(qrb2,'select * from teste where preco='''+Tiravirgula(edit2.Text)+'''',0,1);

    if qrb2.RecordCount > 0 then
    begin
      qrb2.Edit;
      qrb2.FieldByName('ativo').AsInteger := 1;
      qrb2.Post;
      goto x;
    end;
    msql(qrb2,'select * from teste',0,1);
    total:='0';
    while not qrb2.Eof do
    begin
      preco:= FormatFloat('0.00',StrToFloat(qr.FieldByName('preco').AsString)) ;

      if((StrToFloat(total))< StrToFloat(Edit2.Text))then
      begin
       if((StrToFloat(total)+ StrToFloat(preco))> StrToFloat(Edit2.Text))then
       begin
         qrb2.Next;
       end
       else
       begin
        qrb2.Edit;
        qrb2.FieldByName('ativo').AsInteger := 1;
        qrb2.Post;
        total:= FormatFloat('0.00',StrToFloat(total)+StrToFloat(preco)) ;
        qrb2.Next;
       end;
      end;
       if((StrToFloat(total))= StrToFloat(Edit2.Text))then
      begin
        goto x;
      end;
    end;
          }
  x:
  msql(qr2,'select SUM(PRECO)as p from teste WHERE ATIVO=1',0,1);
  Edit1.Text:=qr2.fieldbyname('p').AsString;


end;

procedure TCKConsProd.Fecha1Click(Sender: TObject);
begin
  if transferencia.Visible=true then
  begin
    transferencia.BitBtn1.Click;
  end;
  if baixa.Visible=true then
  begin
    baixa.BitBtn1.Click;
  end;
  Close;
end;

procedure TCKConsProd.txtProdutoChange(Sender: TObject);
begin
  if txtProduto.Text<>'' then
  begin
    msql(qr,'select * from produto where ativo=1 and descricao like '''+txtProduto.Text+'%'' order by descricao asc',0,1);


  end
  else
  begin
    msql(qr,'select * from produto where  ativo=1 order by descricao asc',0,1);
  //  msql(qrb2,'select * from produto where  ativo=1 order by descricao asc',0,1);

  end;
end;

procedure TCKConsProd.Button2Click(Sender: TObject);
label x;
begin
  if cbCaixa.Text = '' then
  begin
    ShowMessage('Caixa é obrigatório');
    goto x;
  end;
  msql(qr4,'select * from produto p where sel=1 order by descricao asc',0,1);
  while not qr4.eof do
  begin
   salvar(qr4,cbCaixa.Text);
   qr4.Next;
  end;
  cbCaixaCSelect(self);
  msql(qr,'update produto set sel=0',0,0);
  msql(qr,'select * from produto where  ativo=1 order by descricao asc',0,1);
  ShowMessage('Caixa: '+cbCaixa.Text);
  x:
end;

procedure TCKConsProd.Button3Click(Sender: TObject);
begin
  {msql(qr3,'delete from produto_caixa where caixa=''MATRIZ''',0,0);
  msql(qr3,'delete from produto_caixa where caixa=''MATRIZ 2''',0,0);
  msql(qr3,'delete from produto_caixa where caixa=''FILIAL''',0,0);
  msql(qr3,'delete from produto_caixa where caixa=''FILIAL 2''',0,0);
  msql(qr3,'delete from produto_caixa where caixa=''ZE DELIVERY''',0,0);  }
  msql(qr4,'select * from produto where sel=1 order by descricao asc',0,1);
  while not qr4.eof do
  begin
    msql(qrCaixas,'select nome from caixas where ativo=1 order by nome asc',0,1);
    while not qrCaixas.eof do
    begin
      salvar(qr4,qrCaixas.fieldbyname('nome').AsString);
      {salvar(qr4,'MATRIZ 2');
      salvar(qr4,'FILIAL');
      salvar(qr4,'FILIAL 2');
      salvar(qr4,'ZE DELIVERY'); }
      qrCaixas.Next;
    end;
    qr4.Next;
  end;
      cbCaixaCSelect(self);
    msql(qr,'update produto set sel=0',0,0);
    msql(qr,'select * from produto where  ativo=1 order by descricao asc',0,1);
  ShowMessage('Todos caixas atualizados');
end;

procedure TCKConsProd.salvar(query: TZQuery; caixa: String);
var id:string;
begin
  id:=  query.fieldbyname('id').AsString;
    msql(qrAcao,'select * from produto_caixa where id_produto='''+id+''' and caixa='''+caixa+'''',0,1);
    if qrAcao.RecordCount = 0 then
    begin
      msql(qr3,'insert into produto_caixa values(null,'''+id+''','''+caixa+''')',0,0);
    end;
    id:='';
end;

procedure TCKConsProd.FormShow(Sender: TObject);
begin
  CarregarCaixasCombo(cbCaixa,qrCaix);
  CarregarCaixasCombo(cbCaixaC,qrCaix);
  msql(qr,'select * from produto where  ativo=1 order by descricao asc',0,1);
end;

procedure TCKConsProd.DBGrid2DblClick(Sender: TObject);
  var rp:integer;
begin
  rp:=application.MessageBox('Deseja excluir o registro?','Confirmação',4);
  if rp=6 then
  begin
    msql(qrAcao,'delete from produto_caixa where id='''+qrC.fieldbyname('id').AsString+'''',0,0);
    IF cbCaixaC.Text<>'' then
    begin
      msql(qrC,'select pc.id,pc.caixa,p.descricao as produto from  produto_caixa pc left join produto p on pc.id_produto=p.id where  pc.caixa = '''+cbCaixaC.Text+''' order by descricao asc',0,1);
    end
    else
    begin
      msql(qrC,'select pc.id,pc.caixa,p.descricao as produto from produto_caixa pc left join produto p on pc.id_produto=p.id  order by descricao asc',0,1);
    end;
  end;

end;

procedure TCKConsProd.cbCaixaCSelect(Sender: TObject);
begin
  IF cbCaixaC.Text<>'' then
  begin
    msql(qrC,'select pc.id,pc.caixa,p.descricao as produto from produto_caixa pc left join produto p on pc.id_produto=p.id where  pc.caixa = '''+cbCaixaC.Text+''' order by descricao asc',0,1);
  end
  else
  begin
    msql(qrC,'select pc.id,pc.caixa,p.descricao as produto from produto_caixa pc left join produto p on pc.id_produto=p.id order by descricao asc',0,1);
  end;
end;

procedure TCKConsProd.txtProd1Change(Sender: TObject);
begin
  IF txtProd1.Text<>'' then
  begin
    msql(qrC,'select pc.id,pc.caixa,p.descricao as produto from produto_caixa pc left join produto p on pc.id_produto=p.id where  p.descricao like '''+txtProd1.Text+'%'' order by descricao asc',0,1);
  end
  else
  begin
    msql(qrC,'select pc.id,pc.caixa,p.descricao as produto from produto_caixa pc left join produto p on pc.id_produto=p.id order by descricao asc',0,1);
  end;
end;

end.
