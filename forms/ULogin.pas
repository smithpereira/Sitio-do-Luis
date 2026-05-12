unit ULogin;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, DateUtils,
  Dialogs, StdCtrls, ExtCtrls, Mask, Buttons, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset, IdBaseComponent, IdComponent, IdRawBase,
  IdRawClient, IdIcmpClient, Grids, DBGrids, ComCtrls;

type
  Tlogin = class(TForm)
    txtUsuario: TLabeledEdit;
    txtSenha: TLabeledEdit;
    Label1: TLabel;
    Label2: TLabel;
    txtData: TMaskEdit;
    btnLogar: TBitBtn;
    btnFechar: TBitBtn;
    query1: TZQuery;
    Button1: TButton;
    Timer1: TTimer;
    qrt: TZQuery;
    cbCaixa: TComboBox;
    qrF11: TZQuery;
    qrAcao: TZQuery;
    btnLogar2: TBitBtn;
    qr: TZQuery;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    qrCaixas: TZQuery;
    Button2: TButton;
    qrTr: TZQuery;
    qrCaix: TZQuery;
    cbConexao: TComboBox;
    Label3: TLabel;
    pb: TProgressBar;
    qrConexao: TZQuery;
    procedure btnFecharClick(Sender: TObject);
    procedure btnLogarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbCaixaKeyPress(Sender: TObject; var Key: Char);
    procedure txtUsuarioKeyPress(Sender: TObject; var Key: Char);
    procedure txtSenhaKeyPress(Sender: TObject; var Key: Char);
    procedure txtDataKeyPress(Sender: TObject; var Key: Char);
    procedure Button1Click(Sender: TObject);
    procedure btnLogar2Click(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure cbConexaoSelect(Sender: TObject);
    procedure txtUsuarioChange(Sender: TObject);
  private
  public
    function ServerOnline(pHost: String): Boolean;
  end;

var
  login: Tlogin;     tentativas:integer; 

implementation

uses  Biblioteca, UPDV,  Udm, ZConnection, UExibirZeDelivery,
  UEncerrar;



{$R *.dfm}

procedure Tlogin.btnFecharClick(Sender: TObject);
begin
  Application.Terminate;
end;

procedure Tlogin.btnLogarClick(Sender: TObject);
  var mes,ano,cbC,host,banco,host2,banco2,serv:string; dat:TDate;
   rp:integer;
  dataInformada: TDateTime;   dia, mesAtual, anoAtual: Word;
label x;
begin
  //192.168.1.110
  cbC:=cbCaixa.Text;
   dataInformada := StrToDate(txtData.Text);

   DecodeDate(Now, anoAtual, mesAtual, dia);

   if (YearOf(dataInformada) = anoAtual) and (MonthOf(dataInformada) = mesAtual) and (DayOf(dataInformada) >= dia) then
    begin

  msql(query1,'select * from usuario where caixa='''+cbCaixa.Text+''' and login='''+txtUsuario.Text+''' and senha='''+txtSenha.Text+''' and ativo=''1''',0,1);
  if (query1.RecordCount>0)then
  begin
    msql(qrAcao,'select * from encerra_caixa where dtCad = '''+convdt(txtData.Text)+''' and caixa='''+cbCaixa.Text+'''',0,1);
    if qrAcao.RecordCount > 0 then
    begin
       if (query1.FieldByName('ac').AsString='1') and (qrAcao.FieldByName('status').AsString='ENCERRADO') then
       begin
         rp:=application.MessageBox('Deseja abrir o caixa?','Confirmação',4);
         if rp=6 then
        begin
            abrirCaixa.showModal;
            goto x;
         end;
       end;
       if (query1.FieldByName('ac').AsString='0') and (qrAcao.FieldByName('status').AsString='ENCERRADO') then
       begin
          showMessage('Caixa já encerrado');
            goto x;

       end;

    end;
           msql(qrAcao,'select * from encerra_caixa where dtCad < '''+convdt(txtData.Text)+''' and caixa='''+cbCaixa.Text+''' AND status =''ABERTO''',0,1);
       if (qrAcao.RecordCount > 0)then
       begin
         showMessage('Caixa do dia: ' +qrAcao.fieldbyname('dtCad').AsString + ' esta em aberto');
         goto x;
       end
       else
       begin
         msql(qrAcao,'select * from encerra_caixa where dtCad = '''+convdt(txtData.Text)+''' and caixa='''+cbCaixa.Text+'''',0,1);
         if (qrAcao.RecordCount = 0)then
         begin
           if (qrAcao.FieldByName('status').AsString='ENCERRADO') then
           begin
             showMessage('Caixa já encerrado');
             goto x;
           end;
           msql(qrAcao,'insert into encerra_caixa values(null,'''+convdt(txtData.Text)+''',now(),NULL,'''+txtUsuario.Text+''','''+cbCaixa.Text+''',''ABERTO'')',0,0);
         end;
       end;

    if query1.FieldByName('ev').AsString='1'  then pdv.autorizaEstorno:=1 else  pdv.autorizaEstorno := 0;
    if query1.FieldByName('md').AsString='1' then pdv.pgControl.Pages[2].TabVisible := true else  pdv.pgControl.Pages[2].TabVisible := False;
    if query1.FieldByName('ce').AsString='1' then pdv.mCE.Visible := true else  pdv.mCE.Visible := False;
    if query1.FieldByName('cc').AsString='1' then pdv.mCC.Visible := true else  pdv.mCC.Visible := False;
    if query1.FieldByName('fm').AsString='1' then pdv.mFM.Visible  := true else  pdv.mFM.Visible := False;
    if query1.FieldByName('cu').AsString='1' then pdv.mCu.Visible := true else  pdv.mCu.Visible := False;
    if query1.FieldByName('r').AsString='1' then pdv.mR.Visible := true else  pdv.mR.Visible := False;
    msql(qrF11,'select ativo from configf11 where caixa='''+cbCaixa.Text+'''',0,1);
    if qrF11.FieldByName('ativo').AsInteger=1 then
    begin
      pdv.cbImpressao:=true;
      pdv.cbImpressaoMesa:=true;
    end
    else
    begin
      pdv.cbImpressao:=false;
      pdv.cbImpressaoMesa:=false;
    end;
    with pdv do
    begin
      data:=convdt(txtData.Text);
      StatusBar1.Panels[0].Text:='Caixa: '+cbCaixa.Text;
      StatusBar1.Panels[1].Text:='Usuário: '+query1.FieldByName('nome').AsString;
      idUsuario:=query1.FieldByName('id').AsString;
      nivel:=query1.FieldByName('nivel').AsString;
      caixa:=cbCaixa.Text;
      StatusBar1.Panels[2].Text:='Data: '+txtData.Text;
      pdv.txtDataEncerra.Text:=txtData.Text;
      pdv.data2:=txtData.Text;
      pdv.usuario:=txtUsuario.Text;
      pdv.txtCaixaFC.Text:=cbCaixa.Text;
    end;
    if cbCaixa.Text='FILIAL 2' THEN
    BEGIN
      pdv.tabMesas.TabVisible:=true;
      pdv.tabZe.TabVisible:=false;
      pdv.tabVNormais.TabVisible:=false;
      pdv.Transmisso1.Visible:=true;
      pdv.pgControl.ActivePageIndex:=1;
    end
    else
    begin
      pdv.tabMesas.TabVisible:=false;
      pdv.tabVNormais.TabVisible:=true;
      pdv.Transmisso1.Visible:=false;
      pdv.tabZe.TabVisible:=false;
      pdv.pgControl.ActivePageIndex:=0;
    end;
    if cbCaixa.Text='FILIAL' THEN
    BEGIN
      pdv.Transmisso1.Visible:=true;
    end;
  if cbCaixa.Text='FILIAL 2' then
  begin
   with pdv do
   begin
      DBGrid2.Columns[0].Visible:=true;
      DBGrid2.Columns[1].Visible:=true;
      DBGrid2.Columns[2].Visible:=true;
      DBGrid2.Columns[3].Visible:=true;
      DBGrid2.Columns[4].Visible:=true;
      DBGrid2.Columns[5].Visible:=true;
      DBGrid2.Columns[6].Visible:=true;
   end;
  end
  else
  begin
   with pdv do
   begin
      DBGrid2.Columns[0].Visible:=true;
      DBGrid2.Columns[1].Visible:=true;
      DBGrid2.Columns[2].Visible:=true;
      DBGrid2.Columns[3].Visible:=true;
      DBGrid2.Columns[4].Visible:=true;
      DBGrid2.Columns[5].Visible:=false;
      DBGrid2.Columns[6].Visible:=false;
   end;
  end;

  if (cbCaixa.Text='ZE DELIVERY') then
  begin
      pdv.txtZe.Text:='ZE DELIVERY';

  pdv.StatusBar1.Panels[2].Text:='Data: '+pdv.data2;
  pdv.caixa :=cbCaixa.Text;
  pdv.usuario:=usuario;
  pdv.tabZe.TabVisible:=true;
  pdv.tabVNormais.TabVisible:=true;
  pdv.tabMD.TabVisible:=true;
  pdv.tabEst.TabVisible:=true;
  pdv.pgControl.ActivePageIndex:=2;
  pdv.show;

  end
  else
  begin
    pdv.Show;
  end;
  login.Hide;
  end
  else
  ShowMessage('Identificação não Confere, acesso Negado! ');
  end
    else
  begin
    if txtUsuario.Text <> 'LUIS' then
    begin
      msql(qrAcao,'select * from encerra_caixa where dtCad = '''+convdt(txtData.Text)+''' and caixa='''+cbCaixa.Text+''' AND status =''ABERTO''',0,1);
      if (qrAcao.RecordCount = 0)then
      begin
        ShowMessage('Data Inválida');
      end;
    end;
  end;

  x:

end;

procedure Tlogin.FormShow(Sender: TObject);
var b:Boolean;
begin
  CarregarCaixasCombo(cbCaixa,qrCaix);
  msql(qrCaixas,'select * from encerra_caixa order by dtCad desc',0,1);
  txtData.Text:=DateToStr(now);

  {msql(qrCaixas,'select * from conexao order by nome asc',0,1);
  cbConexao.Items.Clear;
  cbConexao.Items.Add('');
  with qrCaixas do
  begin
    while not qrCaixas.Eof do
      begin
        cbConexao.Items.Add(qrCaixas.fieldbyname('nome').AsString);
        qrCaixas.Next;
      end;
  end;}
end;

procedure Tlogin.cbCaixaKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtUsuario.SetFocus;
  end;
end;

procedure Tlogin.txtUsuarioKeyPress(Sender: TObject; var Key: Char);
begin
 { if key=#13 then
  begin
    txtSenha.SetFocus;
  end
  else  }
  if key=#27 then
  begin
   // cbCaixa.SetFocus;
    //cbCaixa.DroppedDown:=true;
  end;
end;

procedure Tlogin.txtSenhaKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtData.SetFocus;
  end
  else
  if key=#27 then
  begin
    txtUsuario.SetFocus;
  end;
end;

procedure Tlogin.txtDataKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    btnLogar.SetFocus;
  end
  else
  if key=#27 then
  begin
    txtSenha.SetFocus;
  end;
end;

procedure Tlogin.Button1Click(Sender: TObject);
begin
{  msql(query1,'Select id,descricao, count(descricao)From produto Group by descricao Having Count(descricao) > 1',0,1);
  while(not query1.Eof)do
  begin
    msql(qr,'delete from produto where id='''+query1.fieldbyname('id').AsString+'''',0,0);
    query1.Next;
  end;
  ShowMessage('ok'); }
end;

function Tlogin.ServerOnline(pHost: String): Boolean;
var
  i :byte;
begin

end;

procedure Tlogin.btnLogar2Click(Sender: TObject);
var rp:integer;
  UltimaDataEncerramento, DataAbertura, DataAtual: TDateTime;
  label x, y;
begin
  DataAbertura := StrToDate(txtData.Text);
  msql(query1,'select * from usuario where caixa='''+cbCaixa.Text+''' and login='''+txtUsuario.Text+''' and senha='''+txtSenha.Text+''' and ativo=''1''',0,1);
  if (query1.RecordCount>0)then
  begin

    msql(qrAcao,'select * from encerra_caixa where dtCad = '''+convdt(txtData.Text)+''' and caixa='''+cbCaixa.Text+'''',0,1);
    if (query1.FieldByName('ac').AsString='1') and (qrAcao.FieldByName('status').AsString='ENCERRADO') then
    begin
      rp:=application.MessageBox('Deseja abrir o caixa?','Confirmação',4);
      if rp=6 then
      begin
        abrirCaixa.showModal;
        goto x;
      end;
    end;

    if (query1.FieldByName('ac').AsString='0') and (qrAcao.FieldByName('status').AsString='ENCERRADO') and (txtUsuario.Text <> 'LUIS') then
    begin
      showMessage('Caixa já encerrado');
      goto x;
    end;

    if (txtUsuario.Text <> 'LUIS') then
    begin
   DataAtual := Trunc(Date);
    msql(qrAcao,'SELECT dtCad FROM encerra_caixa WHERE status = ''ABERTO'' and  caixa='''+cbCaixa.Text+'''',0,1);
    if(qrAcao.RecordCount > 0) then
    begin
     ShowMessage('Existe um caixa em aberto. Data: '+qrAcao.FieldByName('dtCad').AsString);
     txtData.Text:=qrAcao.FieldByName('dtCad').AsString;
     goto y;
    end;

    msql(qrAcao,'SELECT dtCad FROM encerra_caixa WHERE status = ''ENCERRADO''  and  caixa='''+cbCaixa.Text+''' order by dtCad desc limit 1',0,1);
    if(qrAcao.RecordCount > 0) then
    begin
      UltimaDataEncerramento := Trunc(qrAcao.FieldByName('dtCad').AsDateTime);
      if( (DataAbertura < UltimaDataEncerramento) or (DataAbertura > DataAtual)) then
      begin
       ShowMessage('Não é possível abrir o caixa na data fornecida.');
       goto x;
      end;
    end;



       end;
       y:
   if query1.FieldByName('ev').AsString='1'  then pdv.autorizaEstorno:=1 else  pdv.autorizaEstorno := 0;
    if query1.FieldByName('md').AsString='1' then pdv.pgControl.Pages[2].TabVisible := true else  pdv.pgControl.Pages[2].TabVisible := False;
    if query1.FieldByName('ce').AsString='1' then pdv.mCE.Visible := true else  pdv.mCE.Visible := False;
    if query1.FieldByName('cc').AsString='1' then pdv.mCC.Visible := true else  pdv.mCC.Visible := False;
    if query1.FieldByName('fm').AsString='1' then pdv.mFM.Visible  := true else  pdv.mFM.Visible := False;
    if query1.FieldByName('cu').AsString='1' then pdv.mCu.Visible := true else  pdv.mCu.Visible := False;
    if query1.FieldByName('r').AsString='1' then pdv.mR.Visible := true else  pdv.mR.Visible := False;
    msql(qrF11,'select ativo from configf11 where caixa='''+cbCaixa.Text+'''',0,1);
    if qrF11.FieldByName('ativo').AsInteger=1 then
    begin
      pdv.cbImpressao:=true;
      pdv.cbImpressaoMesa:=true;
    end
    else
    begin
      pdv.cbImpressao:=false;
      pdv.cbImpressaoMesa:=false;
    end;
    with pdv do
    begin
      data:=convdt(txtData.Text);
      StatusBar1.Panels[0].Text:='Caixa: '+cbCaixa.Text;
      StatusBar1.Panels[1].Text:='Usuário: '+query1.FieldByName('nome').AsString;
      idUsuario:=query1.FieldByName('id').AsString;
      nivel:=query1.FieldByName('nivel').AsString;
      caixa:=cbCaixa.Text;
      StatusBar1.Panels[2].Text:='Data: '+txtData.Text;
      pdv.txtDataEncerra.Text:=txtData.Text;
      pdv.data2:=txtData.Text;
      pdv.usuario:=txtUsuario.Text;
      pdv.txtCaixaFC.Text:=cbCaixa.Text;
    end;
    if cbCaixa.Text='FILIAL 2' THEN
    BEGIN
      pdv.tabMesas.TabVisible:=true;
      pdv.tabZe.TabVisible:=false;
      pdv.tabVNormais.TabVisible:=false;
      pdv.Transmisso1.Visible:=true;
      pdv.pgControl.ActivePageIndex:=1;
    end
    else
    begin
      pdv.tabMesas.TabVisible:=false;
      pdv.tabVNormais.TabVisible:=true;
      pdv.Transmisso1.Visible:=false;
      pdv.tabZe.TabVisible:=false;
      pdv.pgControl.ActivePageIndex:=0;
    end;
    if cbCaixa.Text='FILIAL' THEN
    BEGIN
      pdv.Transmisso1.Visible:=true;
    end;
  if cbCaixa.Text='FILIAL 2' then
  begin
   with pdv do
   begin
      DBGrid2.Columns[0].Visible:=true;
      DBGrid2.Columns[1].Visible:=true;
      DBGrid2.Columns[2].Visible:=true;
      DBGrid2.Columns[3].Visible:=true;
      DBGrid2.Columns[4].Visible:=true;
      DBGrid2.Columns[5].Visible:=true;
      DBGrid2.Columns[6].Visible:=true;
   end;
  end
  else
  begin
   with pdv do
   begin
      DBGrid2.Columns[0].Visible:=true;
      DBGrid2.Columns[1].Visible:=true;
      DBGrid2.Columns[2].Visible:=true;
      DBGrid2.Columns[3].Visible:=true;
      DBGrid2.Columns[4].Visible:=true;
      DBGrid2.Columns[5].Visible:=false;
      DBGrid2.Columns[6].Visible:=false;
   end;
  end;
  msql(qrAcao,'select * from encerra_caixa where dtCad = '''+convdt(txtData.Text)+''' and caixa='''+cbCaixa.Text+'''',0,1);
  if(qrAcao.RecordCount = 0) then
  begin
    msql(qrAcao,'insert into encerra_caixa values(null,'''+convdt(txtData.Text)+''',now(),null,'''+txtUsuario.Text+''','''+cbCaixa.Text+''',''ABERTO'')',0,0);
   end;
  if (cbCaixa.Text='ZE DELIVERY') then
  begin
      pdv.txtZe.Text:='ZE DELIVERY';

  pdv.StatusBar1.Panels[2].Text:='Data: '+pdv.data2;
  msql(qrAcao,'select * from encerra_caixa where dtCad = '''+convdt(txtData.Text)+'''',0,1);
  pdv.StatusBar1.Panels[4].Text:='Status: '+qrAcao.FieldByName('status').AsString;
  pdv.caixa :=cbCaixa.Text;
  pdv.usuario:=usuario;
  pdv.tabZe.TabVisible:=true;
  pdv.tabVNormais.TabVisible:=true;
  pdv.tabMD.TabVisible:=true;
  pdv.tabEst.TabVisible:=true;
  pdv.pgControl.ActivePageIndex:=2;


     msql(qrTr,'select * from atualiza_serv where caixa='''+cbCaixa.Text+''' and dtCad='''+convdt(txtData.Text)+''' and modulo=''ENCERRA CAIXA''',0,1);
    if qrTr.RecordCount > 0 THEN
    BEGIN
      pdv.tabMesas.TabVisible:=false;
      pdv.tabZe.TabVisible:=false;
      pdv.tabVNormais.TabVisible:=false;
      pdv.StatusBar1.Panels[4].Text:='Caixa encerrado e transmitido';
      pdv.naoPodeInserir := true;
    end
    else
    begin
      pdv.naoPodeInserir := false;
    end;
  pdv.show;

  end
  else
  begin
      msql(qrTr,'select * from atualiza_serv where caixa='''+cbCaixa.Text+''' and dtCad='''+convdt(txtData.Text)+''' and modulo=''ENCERRA CAIXA''',0,1);
    if qrTr.RecordCount > 0 THEN
    BEGIN
      pdv.tabMesas.TabVisible:=false;
      pdv.tabZe.TabVisible:=false;
      pdv.tabVNormais.TabVisible:=false;
     pdv.StatusBar1.Panels[4].Text:='Caixa encerrado e transmitido';
      pdv.naoPodeInserir := true;
    end
    else
    begin
      pdv.naoPodeInserir := false;
    end;
    pdv.Show;
  end;




  login.Hide;



  end
  else
  begin
    showMessage('Usuário ou senha inválidos');
  end;
  x:
end;

procedure Tlogin.Timer1Timer(Sender: TObject);
begin
    if(txtUsuario.Text='LUIS')then
    begin
       Button2.Enabled:=true;
    end
    else
    begin
       Button2.Enabled:=false; 
    end;
end;

procedure Tlogin.Button2Click(Sender: TObject);
var rp:integer;
  UltimaDataEncerramento, DataAbertura, DataAtual: TDateTime;
  label x;
begin
  DataAbertura := StrToDate(txtData.Text);
  msql(query1,'select * from usuario where caixa='''+cbCaixa.Text+''' and login='''+txtUsuario.Text+''' and senha='''+txtSenha.Text+''' and ativo=''1''',0,1);
  if (query1.RecordCount>0)then
  begin

    {msql(qrAcao,'select * from encerra_caixa where dtCad = '''+convdt(txtData.Text)+''' and caixa='''+cbCaixa.Text+'''',0,1);
    if (query1.FieldByName('ac').AsString='1') and (qrAcao.FieldByName('status').AsString='ENCERRADO') then
    begin
      rp:=application.MessageBox('Deseja abrir o caixa?','Confirmação',4);
      if rp=6 then
      begin
        abrirCaixa.showModal;
        goto x;
      end;
    end; }

    if (query1.FieldByName('ac').AsString='0') and (qrAcao.FieldByName('status').AsString='ENCERRADO') and (txtUsuario.Text <> 'LUIS') then
    begin
      showMessage('Caixa já encerrado');
      goto x;
    end;

   { if (txtUsuario.Text <> 'LUIS') then
    begin
   DataAtual := Trunc(Date);
    msql(qrAcao,'SELECT dtCad FROM encerra_caixa WHERE status = ''ABERTO'' and  caixa='''+cbCaixa.Text+'''',0,1);
    if(qrAcao.RecordCount > 0) then
    begin
     ShowMessage('Existe um caixa em aberto. Data: '+qrAcao.FieldByName('dtCad').AsString);
     txtData.Text:=qrAcao.FieldByName('dtCad').AsString;
     goto y;
    end;

    msql(qrAcao,'SELECT dtCad FROM encerra_caixa WHERE status = ''ENCERRADO''  and  caixa='''+cbCaixa.Text+''' order by dtCad desc limit 1',0,1);
    if(qrAcao.RecordCount > 0) then
    begin
      UltimaDataEncerramento := Trunc(qrAcao.FieldByName('dtCad').AsDateTime);
      if( (DataAbertura < UltimaDataEncerramento) or (DataAbertura > DataAtual)) then
      begin
       ShowMessage('Não é possível abrir o caixa na data fornecida.');
       goto x;
      end;
    end;
      msql(qrAcao,'select * from encerra_caixa where dtCad = '''+convdt(txtData.Text)+''' and caixa='''+cbCaixa.Text+'''',0,1);
      if(qrAcao.RecordCount = 0) then
      begin
        msql(qrAcao,'insert into encerra_caixa values(null,'''+convdt(txtData.Text)+''',now(),null,'''+txtUsuario.Text+''','''+cbCaixa.Text+''',''ABERTO'')',0,0);
      end;


       end;
       y: }
   if query1.FieldByName('ev').AsString='1'  then pdv.autorizaEstorno:=1 else  pdv.autorizaEstorno := 0;
    if query1.FieldByName('md').AsString='1' then pdv.pgControl.Pages[2].TabVisible := true else  pdv.pgControl.Pages[2].TabVisible := False;
    if query1.FieldByName('ce').AsString='1' then pdv.mCE.Visible := true else  pdv.mCE.Visible := False;
    if query1.FieldByName('cc').AsString='1' then pdv.mCC.Visible := true else  pdv.mCC.Visible := False;
    if query1.FieldByName('fm').AsString='1' then pdv.mFM.Visible  := true else  pdv.mFM.Visible := False;
    if query1.FieldByName('cu').AsString='1' then pdv.mCu.Visible := true else  pdv.mCu.Visible := False;
    if query1.FieldByName('r').AsString='1' then pdv.mR.Visible := true else  pdv.mR.Visible := False;
    msql(qrF11,'select ativo from configf11 where caixa='''+cbCaixa.Text+'''',0,1);
    if qrF11.FieldByName('ativo').AsInteger=1 then
    begin
      pdv.cbImpressao:=true;
      pdv.cbImpressaoMesa:=true;
    end
    else
    begin
      pdv.cbImpressao:=false;
      pdv.cbImpressaoMesa:=false;
    end;
    with pdv do
    begin
      data:=convdt(txtData.Text);
      StatusBar1.Panels[0].Text:='Caixa: '+cbCaixa.Text;
      StatusBar1.Panels[1].Text:='Usuário: '+query1.FieldByName('nome').AsString;
      idUsuario:=query1.FieldByName('id').AsString;
      nivel:=query1.FieldByName('nivel').AsString;
      caixa:=cbCaixa.Text;
      StatusBar1.Panels[2].Text:='Data: '+txtData.Text;
      pdv.txtDataEncerra.Text:=txtData.Text;
      pdv.data2:=txtData.Text;
      pdv.usuario:=txtUsuario.Text;
      pdv.txtCaixaFC.Text:=cbCaixa.Text;
    end;
    if cbCaixa.Text='FILIAL 2' THEN
    BEGIN
      pdv.tabMesas.TabVisible:=true;
      pdv.tabZe.TabVisible:=false;
      pdv.tabVNormais.TabVisible:=false;
      pdv.Transmisso1.Visible:=true;
      pdv.pgControl.ActivePageIndex:=1;
    end
    else
    begin
      pdv.tabMesas.TabVisible:=false;
      pdv.tabVNormais.TabVisible:=true;
      pdv.Transmisso1.Visible:=false;
      pdv.tabZe.TabVisible:=false;
      pdv.pgControl.ActivePageIndex:=0;
    end;
    if cbCaixa.Text='FILIAL' THEN
    BEGIN
      pdv.Transmisso1.Visible:=true;
    end;
  if cbCaixa.Text='FILIAL 2' then
  begin
   with pdv do
   begin
      DBGrid2.Columns[0].Visible:=true;
      DBGrid2.Columns[1].Visible:=true;
      DBGrid2.Columns[2].Visible:=true;
      DBGrid2.Columns[3].Visible:=true;
      DBGrid2.Columns[4].Visible:=true;
      DBGrid2.Columns[5].Visible:=true;
      DBGrid2.Columns[6].Visible:=true;
   end;
  end
  else
  begin
   with pdv do
   begin
      DBGrid2.Columns[0].Visible:=true;
      DBGrid2.Columns[1].Visible:=true;
      DBGrid2.Columns[2].Visible:=true;
      DBGrid2.Columns[3].Visible:=true;
      DBGrid2.Columns[4].Visible:=true;
      DBGrid2.Columns[5].Visible:=false;
      DBGrid2.Columns[6].Visible:=false;
   end;
  end;

  if (cbCaixa.Text='ZE DELIVERY') then
  begin
      pdv.txtZe.Text:='ZE DELIVERY';

  pdv.StatusBar1.Panels[2].Text:='Data: '+pdv.data2;
  msql(qrAcao,'select * from encerra_caixa where dtCad = '''+convdt(txtData.Text)+'''',0,1);
  pdv.StatusBar1.Panels[4].Text:='Status: '+qrAcao.FieldByName('status').AsString;
  pdv.caixa :=cbCaixa.Text;
  pdv.usuario:=usuario;
  pdv.tabZe.TabVisible:=true;
  pdv.tabVNormais.TabVisible:=true;
  pdv.tabMD.TabVisible:=true;
  pdv.tabEst.TabVisible:=true;
  pdv.pgControl.ActivePageIndex:=2;

    msql(qrTr,'select * from atualiza_serv where caixa='''+cbCaixa.Text+''' and dtCad='''+convdt(txtData.Text)+''' and modulo = ''ENCERRA CAIXA''',0,1);
    if qrTr.RecordCount > 0 THEN
    BEGIN
      pdv.tabMesas.TabVisible:=false;
      pdv.tabZe.TabVisible:=false;
      pdv.tabVNormais.TabVisible:=false;
      pdv.naoPodeInserir := true;
            pdv.StatusBar1.Panels[4].Text:='Caixa encerrado e transmitido';
    end
    else
    begin
      pdv.naoPodeInserir := false;
    end;
    if txtUsuario.Text='LUIS' then pdv.cc.Visible := true else  pdv.cc.Visible := False;
  pdv.show;

  end
  else
  begin

    msql(qrTr,'select * from atualiza_serv where caixa='''+cbCaixa.Text+''' and dtCad='''+convdt(txtData.Text)+''' and modulo = ''ENCERRA CAIXA''',0,1);
    if qrTr.RecordCount > 0 THEN
    BEGIN
      pdv.tabMesas.TabVisible:=false;
      pdv.tabZe.TabVisible:=false;
      pdv.tabVNormais.TabVisible:=false;
      pdv.naoPodeInserir := true;
            pdv.StatusBar1.Panels[4].Text:='Caixa encerrado e transmitido';
    end
    else
    begin
      pdv.naoPodeInserir := false;
    end;
        if txtUsuario.Text='LUIS' then pdv.cc.Visible := true else  pdv.cc.Visible := False;
    pdv.Show;
  end;
  login.Hide;



  end
  else
  begin
    showMessage('Usuário ou senha inválidos');
  end;
  x:

end;

procedure Tlogin.cbConexaoSelect(Sender: TObject);
var
  i: Integer;  conexao:string;
begin

 msql(qrConexao,'select ip from conexao where nome = '''+cbConexao.Text+'''',0,1);
 conexao := qrConexao.fieldbyname('ip').AsString;

  // Inicializa ProgressBar
  pb.Position := 0;
  pb.Max := 100;

  if cbConexao.Text <> '' then
  begin
    Screen.Cursor := crHourGlass;
    cbConexao.Enabled := False;

    try
      // Simula progresso inicial
      for i := 1 to 30 do
      begin
        pb.Position := i;
        Sleep(10);
        Application.ProcessMessages;
      end;

      // Tenta conectar
      with dm.banco do
      begin
        Connected := False;
        HostName := conexao;
        Connected := True;
      end;

      // Completa progresso
      for i := 30 to 100 do
      begin
        pb.Position := i;
        Sleep(5);
        Application.ProcessMessages;
      end;

      ShowMessage('Conectado com sucesso!');

    except
      on E: Exception do
      begin
        pb.Position := 0;
        dm.banco.Connected := False;
        ShowMessage('Erro ao conectar: ' + E.Message);
      end;
    end;

    Screen.Cursor := crDefault;
    cbConexao.Enabled := True;
  end;
end;
procedure Tlogin.txtUsuarioChange(Sender: TObject);
begin
  {if(txtUsuario.Text <> '') then
  begin
    if cbConexao.Text = '' then
    begin
      ShowMessage('Conexão é obrigatório');
      txtUsuario.Text:='';
    end;
  end; }
end;

end.

