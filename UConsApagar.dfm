object FrmConsApagar: TFrmConsApagar
  Left = 3
  Top = 119
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Consulta Contas a Pagar'
  ClientHeight = 388
  ClientWidth = 684
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object BtPago: TSpeedButton
    Left = 202
    Top = 352
    Width = 73
    Height = 32
    Caption = 'Pago'
    Flat = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMaroon
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    OnClick = BtPagoClick
  end
  object BtEmAberto: TSpeedButton
    Left = 293
    Top = 352
    Width = 73
    Height = 32
    Caption = 'Em Aberto'
    Flat = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMaroon
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    OnClick = BtEmAbertoClick
  end
  object BtTodas: TSpeedButton
    Left = 383
    Top = 352
    Width = 73
    Height = 32
    Caption = 'Todas'
    Flat = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMaroon
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    OnClick = BtTodasClick
  end
  object BtSair: TSpeedButton
    Left = 605
    Top = 352
    Width = 73
    Height = 32
    Caption = 'Sair'
    Flat = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMaroon
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    OnClick = BtSairClick
  end
  object DBGrid1: TDBGrid
    Left = -1
    Top = 0
    Width = 683
    Height = 345
    DataSource = DSource
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'CODAPAGAR'
        Title.Caption = 'N'#186' T'#237'tulo'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATEMISSAO'
        Title.Caption = 'Data Emiss'#227'o'
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATVENC'
        Title.Caption = 'Data Vencimento'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TIPO'
        Title.Caption = 'Tipo'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NUMERO'
        Title.Caption = 'N'#250'mero'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CLIENTE'
        Title.Caption = 'Fornecedor'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'VALOR'
        Title.Caption = 'Valor'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATALIQUIDA'
        Title.Caption = 'Data Quita'#231#227'o'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'VALORPAGO'
        Title.Caption = 'Valor Pago'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SITUACAO'
        Title.Caption = 'Situa'#231#227'o'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'HISTORICO'
        Title.Caption = 'Hist'#243'rico'
        Visible = True
      end>
  end
  object IBQuery1: TIBQuery
    Database = DM1.Base
    Transaction = DM1.Transaction
    BufferChunks = 1000
    CachedUpdates = False
    SQL.Strings = (
      'select * from CONTAPAGAR')
    Left = 200
    Top = 120
    object IBQuery1CODAPAGAR: TIntegerField
      FieldName = 'CODAPAGAR'
      Origin = 'CONTAPAGAR.CODAPAGAR'
      Required = True
      DisplayFormat = '00000'
    end
    object IBQuery1DATEMISSAO: TDateField
      FieldName = 'DATEMISSAO'
      Origin = 'CONTAPAGAR.DATEMISSAO'
      EditMask = '!99/99/0000;1;_'
    end
    object IBQuery1DATVENC: TDateField
      FieldName = 'DATVENC'
      Origin = 'CONTAPAGAR.DATVENC'
      EditMask = '!99/99/0000;1;_'
    end
    object IBQuery1TIPO: TIBStringField
      FieldName = 'TIPO'
      Origin = 'CONTAPAGAR.TIPO'
    end
    object IBQuery1NUMERO: TIBStringField
      FieldName = 'NUMERO'
      Origin = 'CONTAPAGAR.NUMERO'
      Size = 10
    end
    object IBQuery1CLIENTE: TIBStringField
      FieldName = 'CLIENTE'
      Origin = 'CONTAPAGAR.CLIENTE'
      Size = 40
    end
    object IBQuery1VALOR: TFloatField
      FieldName = 'VALOR'
      Origin = 'CONTAPAGAR.VALOR'
      currency = True
    end
    object IBQuery1DATALIQUIDA: TDateField
      FieldName = 'DATALIQUIDA'
      Origin = 'CONTAPAGAR.DATALIQUIDA'
      EditMask = '!99/99/0000;1;_'
    end
    object IBQuery1VALORPAGO: TFloatField
      FieldName = 'VALORPAGO'
      Origin = 'CONTAPAGAR.VALORPAGO'
      currency = True
    end
    object IBQuery1SITUACAO: TIBStringField
      FieldName = 'SITUACAO'
      Origin = 'CONTAPAGAR.SITUACAO'
    end
    object IBQuery1HISTORICO: TIBStringField
      FieldName = 'HISTORICO'
      Origin = 'CONTAPAGAR.HISTORICO'
      Size = 250
    end
  end
  object IBQuery2: TIBQuery
    Database = DM1.Base
    Transaction = DM1.Transaction
    BufferChunks = 1000
    CachedUpdates = False
    SQL.Strings = (
      'select VALORPAGO from CONTAPAGAR')
    Left = 264
    Top = 144
    object IBQuery2VALORPAGO: TFloatField
      FieldName = 'VALORPAGO'
      Origin = 'CONTAPAGAR.VALORPAGO'
    end
  end
  object DSource: TDataSource
    DataSet = IBQuery1
    Left = 248
    Top = 88
  end
end
