object F_CAD_FORN: TF_CAD_FORN
  Left = 230
  Top = 262
  Caption = 'F_CAD_FORN'
  ClientHeight = 213
  ClientWidth = 479
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  OnShow = FormShow
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 16
    Width = 36
    Height = 13
    Caption = 'C'#243'digo:'
  end
  object Label2: TLabel
    Left = 8
    Top = 40
    Width = 31
    Height = 13
    Caption = 'Nome:'
  end
  object edtCodigo: TEdit
    Left = 48
    Top = 16
    Width = 65
    Height = 21
    TabOrder = 0
  end
  object edtNome: TEdit
    Left = 45
    Top = 43
    Width = 153
    Height = 21
    TabOrder = 1
  end
  object RG_ESTADO: TRadioGroup
    Left = 8
    Top = 72
    Width = 89
    Height = 73
    Caption = 'Estado atual'
    Enabled = False
    ItemIndex = 0
    Items.Strings = (
      'Parado'
      'Inclus'#227'o'
      'Altera'#231#227'o')
    TabOrder = 2
  end
  object BtnIncluir: TButton
    Left = 104
    Top = 80
    Width = 75
    Height = 25
    Caption = 'Inclui'
    TabOrder = 3
    OnClick = BtnIncluirClick
  end
  object BtnAltera: TButton
    Left = 104
    Top = 104
    Width = 75
    Height = 25
    Caption = 'Altera'
    TabOrder = 4
    OnClick = BtnAlteraClick
  end
  object BtnExclui: TButton
    Left = 104
    Top = 128
    Width = 75
    Height = 25
    Caption = 'Exclui'
    TabOrder = 5
    OnClick = BtnExcluiClick
  end
  object DBGrid1: TDBGrid
    Left = 216
    Top = 16
    Width = 265
    Height = 193
    DataSource = DataSource1
    TabOrder = 6
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
  end
  object BtnOK: TButton
    Left = 8
    Top = 176
    Width = 75
    Height = 25
    Caption = 'OK'
    TabOrder = 7
    OnClick = BtnOKClick
  end
  object BtnCancela: TButton
    Left = 88
    Top = 176
    Width = 75
    Height = 25
    Caption = 'Cancela'
    TabOrder = 8
    OnClick = BtnCancelaClick
  end
  object DataSource1: TDataSource
    DataSet = dmDados.qryFornecedores
    Left = 264
    Top = 48
  end
end
