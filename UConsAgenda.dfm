object FrmConsAgenda: TFrmConsAgenda
  Left = 69
  Top = 48
  BorderStyle = bsDialog
  Caption = 'Consultar Agenda'
  ClientHeight = 468
  ClientWidth = 696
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
  object DBGrid1: TDBGrid
    Left = 0
    Top = 57
    Width = 696
    Height = 411
    Align = alClient
    DataSource = DataSource1
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 696
    Height = 57
    Align = alTop
    TabOrder = 1
    object BtExecutar: TSpeedButton
      Left = 456
      Top = 11
      Width = 97
      Height = 33
      Caption = 'Executar'
      Glyph.Data = {
        4E010000424D4E01000000000000760000002800000014000000120000000100
        040000000000D8000000CE0E0000C40E00001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777888888
        7777777700007487784444448877777700007448844444444487777700007444
        444CCCCC444877770000744444C77777C444877700007444447777777C448777
        00007444444777777C88877700007CCCCCCC7777777777770000777777777777
        7777777700007777777777778888887700007C888777777C4444487700007C44
        87777777C4444877000077C44877777884444877000077C44488888444444877
        0000777C4444444444CC487700007777CC444444CC77C7770000777777CCCCCC
        777777770000777777777777777777770000}
      OnClick = BtExecutarClick
    end
    object GroupBox1: TGroupBox
      Left = 3
      Top = -2
      Width = 285
      Height = 55
      TabOrder = 0
      object MaskEdit1: TMaskEdit
        Left = 8
        Top = 16
        Width = 119
        Height = 28
        EditMask = '!99/99/00;1;_'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        MaxLength = 8
        ParentFont = False
        TabOrder = 0
        Text = '  /  /  '
        OnKeyDown = MaskEdit1KeyDown
      end
      object MaskEdit2: TMaskEdit
        Left = 151
        Top = 16
        Width = 119
        Height = 28
        EditMask = '!99/99/00;1;_'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        MaxLength = 8
        ParentFont = False
        TabOrder = 1
        Text = '  /  /  '
      end
    end
  end
  object IBQuery1: TIBQuery
    Database = DM1.Base
    Transaction = DM1.Transaction
    BufferChunks = 1000
    CachedUpdates = False
    SQL.Strings = (
      
        'Select * From  Agenda where Data Between ( :data1) AND (:data2) ' +
        ' ')
    Left = 216
    Top = 136
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'data1'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'data2'
        ParamType = ptUnknown
      end>
  end
  object DataSource1: TDataSource
    DataSet = IBQuery1
    Left = 280
    Top = 192
  end
end
