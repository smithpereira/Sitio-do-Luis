unit Teste;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ZAbstractRODataset, ZAbstractDataset, ZDataset, StdCtrls,
  Grids, DBGrids;

type
  TForm3 = class(TForm)
    query: TZQuery;
    txtNome: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    txtValor: TEdit;
    Button1: TButton;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    queryConsulta: TZQuery;
    procedure txtNomeKeyPress(Sender: TObject; var Key: Char);
    procedure txtValorKeyPress(Sender: TObject; var Key: Char);
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    procedure consultar;
  public
    { Public declarations }
  end;

var
  Form3: TForm3;

implementation

uses Udm;

{$R *.dfm}

procedure TForm3.txtNomeKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtValor.SetFocus;
  end;
end;

procedure TForm3.txtValorKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#27 then
  begin
    txtNome.SetFocus;
  end;
end;

procedure TForm3.Button1Click(Sender: TObject);
begin
   if (txtNome.Text <> '') and (txtValor.Text <> '') then
   begin
     with query do
     begin
       Close;
       SQL.Clear;
       SQL.Add('insert into teste (nome,valor) values('''+txtNome.Text+''','''+txtValor.Text+''') ');
       ExecSQL;
     end;
     txtNome.Clear;
     txtValor.Clear;
     txtNome.SetFocus;
     ShowMessage('Cadastrado com sucesso');
     consultar;
   end
   else
   begin
     ShowMessage('Todos dos campos sao obrigatórios');
   end;
end;

procedure TForm3.FormShow(Sender: TObject);
begin
   consultar;
end;

procedure TForm3.consultar;
begin
       with queryConsulta do
     begin
       Close;
       SQL.Clear;
       SQL.Add('select * from teste');
       Open;
     end;
end;

end.
