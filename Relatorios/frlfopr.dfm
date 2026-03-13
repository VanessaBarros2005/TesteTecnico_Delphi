object F_RL_FOPR: TF_RL_FOPR
  Left = 199
  Top = 236
  Caption = 'F_RL_FOPR'
  ClientHeight = 300
  ClientWidth = 1149
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  Scaled = False
  TextHeight = 13
  object BtnGerarRelatorio: TButton
    Left = 8
    Top = 16
    Width = 201
    Height = 49
    Caption = 'Gera relat'#243'rio'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    OnClick = BtnGerarRelatorioClick
  end
  object RLReport1: TRLReport
    Left = 8
    Top = 80
    Width = 1191
    Height = 1684
    DataSource = DataSource1
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -30
    Font.Name = 'Arial'
    Font.Style = []
    Visible = False
    object RLBand2: TRLBand
      Left = 57
      Top = 169
      Width = 1077
      Height = 56
      object RLDBText1: TRLDBText
        Left = 62
        Top = 5
        Width = 222
        Height = 35
        Margins.Left = 5
        Margins.Top = 5
        Margins.Right = 5
        Margins.Bottom = 5
        DataField = 'FORNECEDOR'
        DataSource = DataSource1
        Text = ''
      end
      object RLDBText2: TRLDBText
        Left = 461
        Top = 5
        Width = 159
        Height = 35
        Margins.Left = 8
        Margins.Top = 8
        Margins.Right = 8
        Margins.Bottom = 8
        DataField = 'PRODUTO'
        DataSource = DataSource1
        Text = ''
      end
      object RLDBText3: TRLDBText
        Left = 857
        Top = 5
        Width = 108
        Height = 35
        Margins.Left = 8
        Margins.Top = 8
        Margins.Right = 8
        Margins.Bottom = 8
        DataField = 'VALOR'
        DataSource = DataSource1
        DisplayMask = 'R$ #,##0.00'
        Text = ''
      end
    end
    object RLBand1: TRLBand
      Left = 57
      Top = 57
      Width = 1077
      Height = 59
      GreenBarColor = clGray
      BandType = btHeader
      Transparent = False
      object RLLabel1: TRLLabel
        Left = 214
        Top = 16
        Width = 610
        Height = 33
        Margins.Left = 5
        Margins.Top = 5
        Margins.Right = 5
        Margins.Bottom = 5
        Alignment = taCenter
        Caption = 'RELAT'#211'RIO DE PRODUTOS POR FORNECEDOR'
        Color = clWhite
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -30
        Font.Name = 'Britannic Bold'
        Font.Style = []
        ParentColor = False
        ParentFont = False
        Transparent = False
      end
    end
    object RLBand3: TRLBand
      Left = 57
      Top = 116
      Width = 1077
      Height = 53
      BandType = btColumnHeader
      object RLLabel2: TRLLabel
        Left = 62
        Top = 10
        Width = 139
        Height = 29
        Margins.Left = 5
        Margins.Top = 5
        Margins.Right = 5
        Margins.Bottom = 5
        Caption = 'Fornecedor'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -24
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLabel3: TRLLabel
        Left = 461
        Top = 10
        Width = 100
        Height = 29
        Margins.Left = 8
        Margins.Top = 8
        Margins.Right = 8
        Margins.Bottom = 8
        Caption = 'Produto'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -24
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLabel4: TRLLabel
        Left = 857
        Top = 10
        Width = 67
        Height = 29
        Margins.Left = 8
        Margins.Top = 8
        Margins.Right = 8
        Margins.Bottom = 8
        Caption = 'Valor'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -24
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
  end
  object DataSource1: TDataSource
    DataSet = dmDados.qryRelatFinal
    Left = 600
    Top = 265
  end
end
