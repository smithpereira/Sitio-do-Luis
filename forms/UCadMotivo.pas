unit UCadMotivo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, StdCtrls, ExtCtrls, Menus, DB,
  ZAbstractRODataset, ZAbstractDataset, ZDataset;

type
  TcadMotivo = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    txtDesc: TLabeledEdit;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    DBGrid1: TDBGrid;
    qrAcao: TZQuery;
    qrCons: TZQuery;
    DataSource1: TDataSource;
    procedure Fechar1Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  cadMotivo: TcadMotivo;  id:string;

implementation

uses Biblioteca, Udm;

{$R *.dfm}

procedure TcadMotivo.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure TcadMotivo.Button1Click(Sender: TObject);
begin
  if txtDesc.Text<>'' then
  begin
    msql(qrAcao,'insert into motivo values(null,''V'','''+txtDesc.Text+''',''1'')',0,0);
    txtDesc.Clear;
    txtDesc.SetFocus;
    Button3.Click;
  end;
end;

procedure TcadMotivo.DBGrid1DblClick(Sender: TObject);
begin
  id:=qrCons.fieldbyname('id').AsString;
  txtDesc.Text:=qrCons.fieldbyname('descricao').AsString;
end;

procedure TcadMotivo.Button2Click(Sender: TObject);
begin
  if id <> '' then
  begin
    msql(qrAcao,'update motivo set ativo=0 where id='''+id+'''',0,0);
    txtDesc.Clear;
    txtDesc.SetFocus;
    Button3.Click;
  end;
end;

procedure TcadMotivo.Button3Click(Sender: TObject);
begin
    msql(qrCons,'select * from motivo where ativo=1 order by descricao asc',0,1);
end;

procedure TcadMotivo.FormShow(Sender: TObject);
begin
  Button3.Click;
end;

end.
