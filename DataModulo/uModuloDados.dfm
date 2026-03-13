object dmDados: TdmDados
  OnCreate = DataModuleCreate
  Height = 1080
  Width = 1440
  PixelsPerInch = 144
  object Conexao_banco: TFDConnection
    Params.Strings = (
      'DriverID=SQLite')
    LoginPrompt = False
    Left = 192
    Top = 120
  end
  object FDPhysSQLiteDriverLink1: TFDPhysSQLiteDriverLink
    Left = 408
    Top = 144
  end
  object qryFornecedores: TFDQuery
    Connection = Conexao_banco
    SQL.Strings = (
      ''
      '')
    Left = 288
    Top = 120
  end
  object qryProdutos: TFDQuery
    Connection = Conexao_banco
    SQL.Strings = (
      ''
      '')
    Left = 208
    Top = 344
  end
  object qryRelacionamento: TFDQuery
    Connection = Conexao_banco
    SQL.Strings = (
      '')
    Left = 408
    Top = 320
  end
  object qryRelatFinal: TFDQuery
    Connection = Conexao_banco
    SQL.Strings = (
      '')
    Left = 368
    Top = 496
  end
  object DataSource1: TDataSource
    DataSet = qryFornecedores
    Left = 584
    Top = 448
  end
  object dsFornecedores: TDataSource
    DataSet = qryFornecedores
    Left = 760
    Top = 264
  end
  object dsProdutos: TDataSource
    DataSet = qryProdutos
    Left = 840
    Top = 432
  end
end
