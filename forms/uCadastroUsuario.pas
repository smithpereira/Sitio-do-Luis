unit uCadastroUsuario;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Menus, Grids, DBGrids, DB,
  ZAbstractRODataset, ZAbstractDataset, ZDataset, Buttons;

type
  TmanterUsuario = class(TForm)
    GroupBox1: TGroupBox;
    txtNome: TLabeledEdit;
    txtLogin: TLabeledEdit;
    txtSenha: TLabeledEdit;
    GroupBox2: TGroupBox;
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    cbcu: TCheckBox;
    cbev: TCheckBox;
    cbmd: TCheckBox;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    query: TZQuery;
    txtCodigo: TEdit;
    cbfm: TCheckBox;
    cbcc: TCheckBox;
    cbce: TCheckBox;
    cbr: TCheckBox;
    cbCaixa: TComboBox;
    btnLogar: TBitBtn;
    btnConsultar: TBitBtn;
    BitBtn2: TBitBtn;
    cbcf: TCheckBox;
    Label1: TLabel;
    cbNivel: TComboBox;
    cbRMD: TCheckBox;
    cbRVPL: TCheckBox;
    cbRFM: TCheckBox;
    cbRG: TCheckBox;
    cbAc: TCheckBox;
    btnExcluir: TBitBtn;
    qrCaix: TZQuery;
    procedure Fechar1Click(Sender: TObject);
    procedure btnConsultarClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure btnLogarClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  manterUsuario: TmanterUsuario;  ac,da,cf,cu,ev,md,fm,cc,ce,r,rmd,rvpl,rfm,rg:string;

implementation

uses Biblioteca, uDm;

{$R *.dfm}

procedure TmanterUsuario.Fechar1Click(Sender: TObject);
begin
close;
end;

procedure TmanterUsuario.btnConsultarClick(Sender: TObject);
begin
  msql(query,'select * from usuario order by nome asc',0,1);
end;

procedure TmanterUsuario.DBGrid1DblClick(Sender: TObject);
begin
   txtCodigo.Text:=query.fieldbyname('id').AsString;
   txtNome.Text:=query.fieldbyname('nome').AsString;
   txtLogin.Text:=query.fieldbyname('login').AsString;
   txtSenha.Text:=query.fieldbyname('senha').AsString;
    cbCaixa.ItemIndex := cbCaixa.Items.IndexOf(query.fieldbyname('caixa').AsString);
    cbNivel.ItemIndex := cbNivel.Items.IndexOf(query.fieldbyname('nivel').AsString);
   if query.fieldbyname('cu').asstring='1' then
    begin
      cbcu.checked:=true;
    end
    else
    begin
      cbcu.checked:=false;
    end;
    if query.fieldbyname('cf').asstring='1' then
    begin
      cbcf.checked:=true;
    end
    else
    begin
      cbcf.checked:=false;
    end;
   if query.fieldbyname('ev').asstring='1' then
    begin
      cbev.checked:=true;
    end
    else
    begin
      cbev.checked:=false;
    end;
   if query.fieldbyname('md').asstring='1' then
    begin
      cbmd.checked:=true;
    end
    else
    begin
      cbmd.checked:=false;
    end;
   if query.fieldbyname('fm').asstring='1' then
    begin
      cbfm.checked:=true;
    end
    else
    begin
      cbfm.checked:=false;
    end;
   if query.fieldbyname('cc').asstring='1' then
    begin
      cbcc.checked:=true;
    end
    else
    begin
      cbcc.checked:=false;
    end;
   if query.fieldbyname('ce').asstring='1' then
    begin
      cbce.checked:=true;
    end
    else
    begin
      cbce.checked:=false;
    end;
   if query.fieldbyname('r').asstring='1' then
    begin
      cbr.checked:=true;
    end
    else
    begin
      cbr.checked:=false;
    end;
   if query.fieldbyname('rmd').asstring='1' then
    begin
      cbRMD.checked:=true;
    end
    else
    begin
      cbRMD.checked:=false;
    end;
   if query.fieldbyname('rvpl').asstring='1' then
    begin
      cbRVPL.checked:=true;
    end
    else
    begin
      cbRVPL.checked:=false;
    end;
   if query.fieldbyname('rfm').asstring='1' then
    begin
      cbRFM.checked:=true;
    end
    else
    begin
      cbRFM.checked:=false;
    end;
   if query.fieldbyname('rg').asstring='1' then
    begin
      cbRG.checked:=true;
    end
    else
    begin
      cbRG.checked:=false;
    end;
       if query.fieldbyname('ac').asstring='1' then
    begin
      cbAC.checked:=true;
    end
    else
    begin
      cbAC.checked:=false;
    end;
end;

procedure TmanterUsuario.btnLogarClick(Sender: TObject);
begin
   if cbAc.Checked=true then begin ac:='1'; end else begin ac:='0'; end;
   da:='0';
   if cbcf.Checked=true then begin cf:='1'; end else begin cf:='0'; end;
   if cbcu.Checked=true then begin cu:='1'; end else begin cu:='0'; end;
   if cbev.Checked=true then begin ev:='1'; end else begin ev:='0'; end;
   if cbmd.Checked=true then begin md:='1'; end else begin md:='0'; end;
   if cbfm.Checked=true then begin fm:='1'; end else begin fm:='0'; end;
   if cbcc.Checked=true then begin cc:='1'; end else begin cc:='0'; end;
   if cbce.Checked=true then begin ce:='1'; end else begin ce:='0'; end;
   if cbr.Checked=true then begin r:='1'; end else begin r:='0'; end;
   if cbRMD.Checked=true then begin rmd:='1'; end else begin rmd:='0'; end;
   if cbRVPL.Checked=true then begin rvpl:='1'; end else begin rvpl:='0'; end;
   if cbfm.Checked=true then begin rfm:='1'; end else begin rfm:='0'; end;
   if cbRG.Checked=true then begin rg:='1'; end else begin rg:='0'; end;
   if(txtNome.Text <>'')and (txtLogin.Text <>'') and (txtSenha.Text <>'') and (cbCaixa.Text<>'') then                                                                                                                                                                                                                                                                      //situacao,caixa,usu,sm,ac
   begin
     msql(query,'insert into usuario(nome,login,senha,ev,md,fm,r,caixa,ativo,ce,cc,cu,cf,nivel,rmd,rvpl,rfm,rg,da,ac) values('''+txtNome.Text+''','''+txtLogin.Text+''','''+txtSenha.Text+''','''+ev+''','''+md+''','''+fm+''','''+r+''','''+cbCaixa.Text+''',''1'','''+ce+''','''+cc+''','''+cu+''','''+cf+''','''+cbNivel.Text+''','''+rmd+''','''+rvpl+''','''+rfm+''','''+rg+''','''+da+''','''+ac+''')',0,0);
     txtNome.Clear;
     txtLogin.Clear;
     txtSenha.Clear;
     cbCaixa.ItemIndex:=-1;
     ShowMessage('Registro gravado com sucesso');
     btnConsultar.Click;

   end
   else
   begin
     ShowMessage('Todos os Campos são Obrigatórios');
   end;
end;

procedure TmanterUsuario.BitBtn1Click(Sender: TObject);
begin
  msql(query,'select * from usuario where ativo=''1'' order by nome asc',0,1);
end;

procedure TmanterUsuario.BitBtn2Click(Sender: TObject);
begin
   da:='0';
   if cbAc.Checked=true then begin ac:='1'; end else begin ac:='0'; end;
   if cbcf.Checked=true then begin cf:='1'; end else begin cf:='0'; end;
   if cbcu.Checked=true then begin cu:='1'; end else begin cu:='0'; end;
   if cbev.Checked=true then begin ev:='1'; end else begin ev:='0'; end;
   if cbmd.Checked=true then begin md:='1'; end else begin md:='0'; end;
   if cbfm.Checked=true then begin fm:='1'; end else begin fm:='0'; end;
   if cbcc.Checked=true then begin cc:='1'; end else begin cc:='0'; end;
   if cbce.Checked=true then begin ce:='1'; end else begin ce:='0'; end;
   if cbr.Checked=true then begin r:='1'; end else begin r:='0'; end;
   if cbRMD.Checked=true then begin rmd:='1'; end else begin rmd:='0'; end;
   if cbRVPL.Checked=true then begin rvpl:='1'; end else begin rvpl:='0'; end;
   if cbfm.Checked=true then begin rfm:='1'; end else begin rfm:='0'; end;
   if cbRG.Checked=true then begin rg:='1'; end else begin rg:='0'; end;
   if(txtNome.Text <>'')and (txtLogin.Text <>'') and (txtSenha.Text <>'')and (txtCodigo.text<>'') and (cbCaixa.Text<>'') then
   begin
     msql(query,'update usuario set nivel='''+cbNivel.Text+''',nome='''+txtNome.Text+''',login='''+txtLogin.Text+''',senha='''+txtSenha.Text+''',caixa='''+cbCaixa.Text+''',ev='''+ev+''',md='''+md+''',cu='''+cu+''',fm='''+fm+''',cc='''+cc+''',r='''+r+''',cf='''+cf+''',rmd='''+rmd+''',rvpl='''+rvpl+''',rfm='''+rfm+''',rg='''+rg+''',da='''+da+''',ac='''+ac+''' where id='''+txtCodigo.Text+'''',0,0);
     cbCaixa.ItemIndex:=-1;
     txtNome.Clear;
     txtLogin.Clear;
     txtSenha.Clear;
     txtCodigo.Clear;
     ShowMessage('Registro alterado com sucesso');
     btnConsultar.Click;
   end
   else
   begin
     ShowMessage('Todos os Campos são Obrigatórios, ou Falta selecionar um Usuário');
   end;
end;

procedure TmanterUsuario.btnExcluirClick(Sender: TObject);
begin
  msql(query,'update usuario set ativo=''0'' where id='''+txtCodigo.Text+'''',0,0);
  btnConsultar.Click;
  DBGrid1DblClick(Sender);
end;

procedure TmanterUsuario.FormShow(Sender: TObject);
begin
  CarregarCaixasCombo(cbCaixa,qrCaix);
end;

end.
