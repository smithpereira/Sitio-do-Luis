unit UBackup;

interface

uses Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, Dialogs,ShellApi,
  StdCtrls, ExtCtrls, Menus;
type
  Tbackup = class(TForm)
    Button1: TButton;
    Timer1: TTimer;
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    procedure Button1Click(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure Fechar1Click(Sender: TObject);
  private

  public

  end;

var
  backup: Tbackup;

implementation

uses StrUtils;

{$R *.dfm}

{ TForm1 }



procedure Tbackup.Button1Click(Sender: TObject);
var s,n:string;    vFile : PAnsiChar;
i: integer;
sr: TSearchRec;
begin
  //apaga todo diretorio
  I := FindFirst('D:\backup_banco_dedados\*.*', faAnyFile, SR);
  while I = 0 do
  begin
    DeleteFile('D:\backup_banco_dedados\' + SR.Name);
    I := FindNext(SR);
  end;

  //cria backup
   n:='D:\backup_banco_dedados\Backup_'+FormatDateTime('DDMMYYY',strtodate(DateToStr(now)))+'_'+AnsiReplaceStr(TimeToStr(Now),':','');
   S := 'C:\Program Files\MySQL\MySQL Server 5.5\bin'; // caminho para o MYSQL ( pasta bin )
   ChDir(s);
   ShowMessage(n);
   vFile := PAnsiChar('cmd /c mysqldump -u root -p --password=luis123 -c -e --databases sssistemas_sitio > '+n+'.sql');
   WinExec(vFile ,SW_HIDE);
end;

procedure Tbackup.Timer1Timer(Sender: TObject);
begin
  if TimeToStr(Time) = TimeToStr(StrToTime('14:43:30')) then
  begin
    Button1.Click;
    Timer1.Enabled:=false;
  end;
end;

procedure Tbackup.Fechar1Click(Sender: TObject);
begin
  close;
end;

end.
