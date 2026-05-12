unit UExcluirTodasVendas;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, DB, ZAbstractRODataset, ZAbstractDataset,
  ZDataset, Menus;

type
  TexcluirVendas = class(TForm)
    txtDt1: TDateTimePicker;
    Label1: TLabel;
    Button1: TButton;
    qrAcao: TZQuery;
    qrCons: TZQuery;
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    procedure Button1Click(Sender: TObject);
    procedure Fechar1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  excluirVendas: TexcluirVendas;   caixa:string;

implementation

uses Biblioteca, Udm;

{$R *.dfm}

procedure TexcluirVendas.Button1Click(Sender: TObject);
var idCliente,idVendas:string;
begin
    msql(qrCons,'select * from vendas where caixa=''MATRIZ'' and  dataCadastro ='''+convdt(DateToStr(txtDt1.Date))+'''',0,1);
    while(not qrCons.Eof)do
    begin
      idCliente := qrCons.fieldbyname('id_cliente').AsString;
      idVendas := qrCons.fieldbyname('id').AsString;
      if idCliente <> '' then
      begin
        msql(qrAcao,'delete from pagamentos where id_cliente = '''+idCliente+'''',0,0);
      end;
       msql(qrAcao,'delete from itens_vendas where id_vendas = '''+idVendas+'''',0,0);
       msql(qrAcao,'delete from vendas_pgto where id_venda = '''+idVendas+'''',0,0);
       msql(qrAcao,'delete from controleEstoque where cv = '''+idVendas+'''',0,0);
       msql(qrAcao,'delete from formapgto where id_vendas = '''+idVendas+'''',0,0);
      qrCons.Next;
    end;
    msql(qrAcao,'delete from vendas where dataCadastro ='''+convdt(DateToStr(txtDt1.Date))+''' ',0,0);
    msql(qrAcao,'delete from mov where dataCadastro ='''+convdt(DateToStr(txtDt1.Date))+''' ',0,0);
    show
end;

procedure TexcluirVendas.Fechar1Click(Sender: TObject);
begin
close;
end;

end.
