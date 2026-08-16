object FrmConsAReceb: TFrmConsAReceb
  Left = 30
  Top = 76
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Consulta Contas a Receber'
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
    Left = 204
    Top = 351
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
  object BtAberto: TSpeedButton
    Left = 295
    Top = 350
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
    OnClick = BtAbertoClick
  end
  object Todas: TSpeedButton
    Left = 388
    Top = 350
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
    OnClick = TodasClick
  end
  object BtSair: TSpeedButton
    Left = 604
    Top = 350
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
    Top = -1
    Width = 684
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
        FieldName = 'CODRECEB'
        Title.Caption = 'N'#186' T'#237'tulo'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATEMISSAO'
        Title.Caption = 'Data Emiss'#227'o'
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
        Title.Caption = 'Cliente'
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
        FieldName = 'PARCELA'
        Title.Caption = 'Parcela '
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
      'select * from CONTRECEB')
    Left = 160
    Top = 120
    object IBQuery1CODRECEB: TIntegerField
      FieldName = 'CODRECEB'
      Origin = 'CONTRECEB.CODRECEB'
      Required = True
      DisplayFormat = '00000'
    end
    object IBQuery1DATEMISSAO: TDateField
      FieldName = 'DATEMISSAO'
      Origin = 'CONTRECEB.DATEMISSAO'
      EditMask = '!99/99/0000;1;_'
    end
    object IBQuery1DATVENC: TDateField
      FieldName = 'DATVENC'
      Origin = 'CONTRECEB.DATVENC'
      EditMask = '!99/99/0000;1;_'
    end
    object IBQuery1TIPO: TIBStringField
      FieldName = 'TIPO'
      Origin = 'CONTRECEB.TIPO'
    end
    object IBQuery1NUMERO: TIBStringField
      FieldName = 'NUMERO'
      Origin = 'CONTRECEB.NUMERO'
      Size = 10
    end
    object IBQuery1CLIENTE: TIBStringField
      FieldName = 'CLIENTE'
      Origin = 'CONTRECEB.CLIENTE'
      Size = 40
    end
    object IBQuery1VALOR: TFloatField
      FieldName = 'VALOR'
      Origin = 'CONTRECEB.VALOR'
      currency = True
    end
    object IBQuery1DATALIQUIDA: TDateField
      FieldName = 'DATALIQUIDA'
      Origin = 'CONTRECEB.DATALIQUIDA'
      EditMask = '!99/99/0000;1;_'
    end
    object IBQuery1VALORPAGO: TFloatField
      FieldName = 'VALORPAGO'
      Origin = 'CONTRECEB.VALORPAGO'
      currency = True
    end
    object IBQuery1SITUACAO: TIBStringField
      FieldName = 'SITUACAO'
      Origin = 'CONTRECEB.SITUACAO'
    end
    object IBQuery1PARCELA: TIBStringField
      FieldName = 'PARCELA'
      Origin = 'CONTRECEB.PARCELA'
      Size = 5
    end
    object IBQuery1HISTORICO: TIBStringField
      FieldName = 'HISTORICO'
      Origin = 'CONTRECEB.HISTORICO'
      Size = 250
    end
  end
  object IBQuery2: TIBQuery
    Database = DM1.Base
    Transaction = DM1.Transaction
    BufferChunks = 1000
    CachedUpdates = False
    SQL.Strings = (
      'select SITUACAO from CONTRECEB')
    Left = 248
    Top = 144
    object IBQuery2SITUACAO: TIBStringField
      FieldName = 'SITUACAO'
      Origin = 'CONTRECEB.SITUACAO'
    end
  end
  object DSource: TDataSource
    DataSet = IBQuery1
    Left = 224
    Top = 88
  end
end
