object dm: Tdm
  OldCreateOrder = False
  Left = 627
  Top = 324
  Height = 238
  Width = 365
  object banco2: TZConnection
    Protocol = 'mysql-5'
    HostName = '192.168.1.3'
    Port = 3306
    Database = 'sssistemas_sitio_v2'
    User = 'root'
    Password = 'luis123'
    Left = 120
    Top = 80
  end
  object banco: TZConnection
    Protocol = 'mysql'
    HostName = '192.168.1.110'
    Port = 3306
    Database = 'sssistemas_sitio_v2'
    User = 'root'
    Password = 'luis123'
    Left = 32
    Top = 40
  end
  object bancoServidor: TZConnection
    Protocol = 'mysql'
    HostName = '192.168.1.110'
    Port = 3306
    Database = 'sssistemas_sitio_v2'
    User = 'root'
    Password = 'luis123'
    Left = 224
    Top = 88
  end
end
