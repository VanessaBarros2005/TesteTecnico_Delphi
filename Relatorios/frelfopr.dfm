object F_REL_FOPR: TF_REL_FOPR
  Left = 170
  Top = 219
  Caption = 'F_REL_FOPR'
  ClientHeight = 404
  ClientWidth = 615
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  OnShow = FormShow
  TextHeight = 13
  object DBGrid1: TDBGrid
    Left = 8
    Top = 95
    Width = 618
    Height = 301
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
  end
  object Panel1: TPanel
    Left = 8
    Top = 30
    Width = 609
    Height = 67
    TabOrder = 1
    object Label1: TLabel
      Left = 16
      Top = 6
      Width = 98
      Height = 16
      Caption = 'C'#243'd.Fornecedor'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -14
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 176
      Top = 6
      Width = 75
      Height = 16
      Caption = 'C'#243'd.Produto'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -14
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object cbFornecedor: TDBLookupComboBox
      Left = 16
      Top = 22
      Width = 145
      Height = 21
      ListSource = dmDados.dsFornecedores
      TabOrder = 0
    end
    object cbProdutos: TDBLookupComboBox
      Left = 176
      Top = 22
      Width = 145
      Height = 21
      ListSource = dmDados.dsProdutos
      TabOrder = 1
    end
    object BtnExcluir: TButton
      Left = 456
      Top = 18
      Width = 75
      Height = 25
      Caption = 'Exclui'
      TabOrder = 2
      OnClick = BtnExcluirClick
    end
    object BtnIncluir: TButton
      Left = 346
      Top = 18
      Width = 75
      Height = 25
      Caption = 'Inclui'
      TabOrder = 3
      OnClick = BtnIncluirClick
    end
  end
  object DataSource1: TDataSource
    DataSet = dmDados.qryRelacionamento
    Left = 256
    Top = 128
  end
end
