object F_MENU: TF_MENU
  Left = 120
  Top = 162
  BorderStyle = bsSingle
  Caption = 'F_MENU'
  ClientHeight = 155
  ClientWidth = 225
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  TextHeight = 13
  object BtnFornecedores: TButton
    Left = 0
    Top = 8
    Width = 220
    Height = 40
    Cursor = crHandPoint
    Caption = 'Cadastro de Fornecedores'
    TabOrder = 0
    OnClick = BtnFornecedoresClick
  end
  object BtnProdutos: TButton
    Left = 0
    Top = 48
    Width = 220
    Height = 40
    Cursor = crHandPoint
    Caption = 'Cadastro de Produtos'
    TabOrder = 1
    OnClick = BtnProdutosClick
  end
  object BtnRelFornProdut: TButton
    Left = 0
    Top = 80
    Width = 220
    Height = 40
    Cursor = crHandPoint
    Caption = 'Relac Fornecedor x Produto'
    TabOrder = 2
    OnClick = BtnRelFornProdutClick
  end
  object BtnRelatorio: TButton
    Left = 0
    Top = 112
    Width = 220
    Height = 40
    Cursor = crHandPoint
    Caption = 'Relat'#243'rio'
    TabOrder = 3
    OnClick = BtnRelatorioClick
  end
end
