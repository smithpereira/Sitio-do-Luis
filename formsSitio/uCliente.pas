unit uCliente;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, DB, ZAbstractRODataset, ZAbstractDataset, ZDataset,
  StdCtrls, ExtCtrls, Grids, DBGrids;

type
  Tcliente = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    DBGrid1: TDBGrid;
    txtnome: TLabeledEdit;
    DataSource1: TDataSource;
    qr: TZQuery;
    Button1: TButton;
    procedure Fechar1Click(Sender: TObject);
    procedure txtnomeChange(Sender: TObject);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure txtnomeKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  cliente: Tcliente;

implementation

uses Biblioteca, Udm, UPDV;

{$R *.dfm}

procedure Tcliente.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure Tcliente.txtnomeChange(Sender: TObject);
begin
  if txtnome.Text<>'' then
  begin
    msql(qr,'select id,nome from cliente where ativo=1 and nome like '''+txtnome.Text+'%'' order by nome',0,1);
  end;
end;

procedure Tcliente.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    if pdv.tabVNormais.Visible=true then
    begin
      pdv.idCliente:=qr.fieldbyname('id').AsString;
      pdv.lbCliente.Caption:='Cliente: '+qr.fieldbyname('nome').AsString;
      pdv.lbCliente.Visible:=true;
      pdv.txtFiado.SetFocus;
    end
    else
    if pdv.tabMesas.Visible=true then
    begin
      pdv.idCliente:=qr.fieldbyname('id').AsString;
      pdv.lbClienteM.Caption:='Cliente: '+qr.fieldbyname('nome').AsString;
      pdv.lbClienteM.Visible:=true;
      pdv.txtFM.SetFocus;
    end;
    close;
  end;
end;

procedure Tcliente.Button1Click(Sender: TObject);
begin
  if txtNome.Text <> '' then
  begin
    msql(qr,'select nome from cliente where nome='''+txtNome.Text+'''',0,1);
    if qr.RecordCount=1 then
    begin
      ShowMessage('Cliente Já existe');
    end
    else
    begin
      msql(qr,'insert into cliente (nome,ativo,func) values ('''+txtNome.Text+''',''1'',''NAO'')',0,0);
  txtnome.Clear;
      txtnome.SetFocus;
    end;
  end;
end;

procedure Tcliente.FormShow(Sender: TObject);
begin
  txtnome.SetFocus;
end;

procedure Tcliente.txtnomeKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  DBGrid1.SetFocus;
end;

end.
