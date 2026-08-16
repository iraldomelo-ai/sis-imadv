object FrmAcomp: TFrmAcomp
  Left = 63
  Top = 102
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Acompanhamento de Processos'
  ClientHeight = 429
  ClientWidth = 663
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = -1
    Top = 32
    Width = 665
    Height = 165
    Enabled = False
    TabOrder = 0
    object Label1: TLabel
      Left = 8
      Top = 16
      Width = 40
      Height = 13
      Caption = 'C'#243'digo'
      FocusControl = Codigo
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 89
      Top = 16
      Width = 71
      Height = 13
      Caption = 'N'#186' Processo'
      FocusControl = NProcesso
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 8
      Top = 62
      Width = 117
      Height = 13
      Caption = 'Local de Tramita'#231#227'o'
      FocusControl = LocalTran
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 591
      Top = 62
      Width = 33
      Height = 13
      Caption = 'Pasta'
      FocusControl = Pasta
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 580
      Top = 15
      Width = 28
      Height = 13
      Caption = 'Data'
      FocusControl = Data
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label6: TLabel
      Left = 256
      Top = 16
      Width = 40
      Height = 13
      Caption = 'Cliente'
      FocusControl = Cliente
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 288
      Top = 62
      Width = 58
      Height = 13
      Caption = 'Advogado'
      FocusControl = Advogado
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object BtLancar: TSpeedButton
      Left = 191
      Top = 30
      Width = 60
      Height = 24
      Enabled = False
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF003333330B7FFF
        FFB0333333777F3333773333330B7FFFFFB0333333777F3333773333330B7FFF
        FFB0333333777F3333773333330B7FFFFFB03FFFFF777FFFFF77000000000077
        007077777777777777770FFFFFFFF00077B07F33333337FFFF770FFFFFFFF000
        7BB07F3FF3FFF77FF7770F00F000F00090077F77377737777F770FFFFFFFF039
        99337F3FFFF3F7F777FF0F0000F0F09999937F7777373777777F0FFFFFFFF999
        99997F3FF3FFF77777770F00F000003999337F773777773777F30FFFF0FF0339
        99337F3FF7F3733777F30F08F0F0337999337F7737F73F7777330FFFF0039999
        93337FFFF7737777733300000033333333337777773333333333}
      NumGlyphs = 2
      OnClick = BtLancarClick
    end
    object Label8: TLabel
      Left = 8
      Top = 120
      Width = 70
      Height = 13
      Caption = 'Data Acomp'
      FocusControl = DataAcomp
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label9: TLabel
      Left = 86
      Top = 120
      Width = 42
      Height = 13
      Caption = 'Hor'#225'rio'
      FocusControl = Horario
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label10: TLabel
      Left = 161
      Top = 120
      Width = 58
      Height = 13
      Caption = 'Descri'#231#227'o'
      FocusControl = Descricao
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Panel2: TPanel
      Left = 3
      Top = 106
      Width = 660
      Height = 9
      BorderStyle = bsSingle
      TabOrder = 10
    end
    object Codigo: TDBEdit
      Left = 8
      Top = 32
      Width = 73
      Height = 21
      DataField = 'CODAC'
      DataSource = DataSource1
      Enabled = False
      TabOrder = 0
    end
    object NProcesso: TDBEdit
      Left = 89
      Top = 32
      Width = 96
      Height = 21
      DataField = 'CODACPROC'
      DataSource = DataSource1
      Enabled = False
      TabOrder = 1
    end
    object LocalTran: TDBEdit
      Left = 8
      Top = 78
      Width = 273
      Height = 21
      DataField = 'LOCALTRAN'
      DataSource = DataSource1
      Enabled = False
      TabOrder = 4
    end
    object Pasta: TDBEdit
      Left = 591
      Top = 78
      Width = 70
      Height = 21
      DataField = 'PASTAPROC'
      DataSource = DataSource1
      Enabled = False
      TabOrder = 6
    end
    object Data: TDBEdit
      Left = 580
      Top = 31
      Width = 81
      Height = 21
      DataField = 'DATAPROC'
      DataSource = DataSource1
      Enabled = False
      TabOrder = 3
    end
    object Cliente: TDBEdit
      Left = 256
      Top = 32
      Width = 318
      Height = 21
      DataField = 'CLIENTEPROC'
      DataSource = DataSource1
      Enabled = False
      TabOrder = 2
    end
    object Advogado: TDBEdit
      Left = 288
      Top = 78
      Width = 298
      Height = 21
      DataField = 'ADVOGADO'
      DataSource = DataSource1
      Enabled = False
      TabOrder = 5
    end
    object DataAcomp: TDBEdit
      Left = 8
      Top = 136
      Width = 73
      Height = 21
      DataField = 'DATAAC'
      DataSource = DataSource1
      TabOrder = 7
    end
    object Horario: TDBEdit
      Left = 86
      Top = 136
      Width = 69
      Height = 21
      DataField = 'HORARIOAC'
      DataSource = DataSource1
      TabOrder = 8
    end
    object Descricao: TDBEdit
      Left = 161
      Top = 136
      Width = 499
      Height = 21
      DataField = 'DESCRICAOAC'
      DataSource = DataSource1
      TabOrder = 9
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 663
    Height = 37
    Align = alTop
    TabOrder = 1
    object BtNovo: TSpeedButton
      Left = -1
      Top = 0
      Width = 75
      Height = 34
      Caption = 'Novo'
      Flat = True
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333000000
        000033333377777777773333330FFFFFFFF03FF3FF7FF33F3FF700300000FF0F
        00F077F777773F737737E00BFBFB0FFFFFF07773333F7F3333F7E0BFBF000FFF
        F0F077F3337773F3F737E0FBFBFBF0F00FF077F3333FF7F77F37E0BFBF00000B
        0FF077F3337777737337E0FBFBFBFBF0FFF077F33FFFFFF73337E0BF0000000F
        FFF077FF777777733FF7000BFB00B0FF00F07773FF77373377373330000B0FFF
        FFF03337777373333FF7333330B0FFFF00003333373733FF777733330B0FF00F
        0FF03333737F37737F373330B00FFFFF0F033337F77F33337F733309030FFFFF
        00333377737FFFFF773333303300000003333337337777777333}
      NumGlyphs = 2
      OnClick = BtNovoClick
    end
    object BtEditar: TSpeedButton
      Left = 75
      Top = 0
      Width = 75
      Height = 34
      Caption = 'Editar'
      Flat = True
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333FF3333333333333C0C333333333333F777F3333333333CC0F0C3
        333333333777377F33333333C30F0F0C333333337F737377F333333C00FFF0F0
        C33333F7773337377F333CC0FFFFFF0F0C3337773F33337377F3C30F0FFFFFF0
        F0C37F7373F33337377F00FFF0FFFFFF0F0C7733373F333373770FFFFF0FFFFF
        F0F073F33373F333373730FFFFF0FFFFFF03373F33373F333F73330FFFFF0FFF
        00333373F33373FF77333330FFFFF000333333373F333777333333330FFF0333
        3333333373FF7333333333333000333333333333377733333333333333333333
        3333333333333333333333333333333333333333333333333333}
      NumGlyphs = 2
      OnClick = BtEditarClick
    end
    object BtSalvar: TSpeedButton
      Left = 152
      Top = 0
      Width = 75
      Height = 34
      Caption = 'Salvar'
      Enabled = False
      Flat = True
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333FFFFFFFFFFFFF33000077777770033377777777777773F000007888888
        00037F3337F3FF37F37F00000780088800037F3337F77F37F37F000007800888
        00037F3337F77FF7F37F00000788888800037F3337777777337F000000000000
        00037F3FFFFFFFFFFF7F00000000000000037F77777777777F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF07037F7F33333333777F000FFFFFFFFF
        0003737FFFFFFFFF7F7330099999999900333777777777777733}
      NumGlyphs = 2
      OnClick = BtSalvarClick
    end
    object BtCancelar: TSpeedButton
      Left = 229
      Top = 0
      Width = 75
      Height = 34
      Caption = 'Cancelar'
      Flat = True
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333FFFFF3333333333999993333333333F77777FFF333333999999999
        33333337777FF377FF3333993370739993333377FF373F377FF3399993000339
        993337777F777F3377F3393999707333993337F77737333337FF993399933333
        399377F3777FF333377F993339903333399377F33737FF33377F993333707333
        399377F333377FF3377F993333101933399377F333777FFF377F993333000993
        399377FF3377737FF7733993330009993933373FF3777377F7F3399933000399
        99333773FF777F777733339993707339933333773FF7FFF77333333999999999
        3333333777333777333333333999993333333333377777333333}
      NumGlyphs = 2
      OnClick = BtCancelarClick
    end
    object BtExcluir: TSpeedButton
      Left = 306
      Top = 0
      Width = 75
      Height = 34
      Caption = 'Excluir'
      Flat = True
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333000000000
        3333333777777777F3333330F777777033333337F3F3F3F7F3333330F0808070
        33333337F7F7F7F7F3333330F080707033333337F7F7F7F7F3333330F0808070
        33333337F7F7F7F7F3333330F080707033333337F7F7F7F7F3333330F0808070
        333333F7F7F7F7F7F3F33030F080707030333737F7F7F7F7F7333300F0808070
        03333377F7F7F7F773333330F080707033333337F7F7F7F7F333333070707070
        33333337F7F7F7F7FF3333000000000003333377777777777F33330F88877777
        0333337FFFFFFFFF7F3333000000000003333377777777777333333330777033
        3333333337FFF7F3333333333000003333333333377777333333}
      NumGlyphs = 2
      OnClick = BtExcluirClick
    end
    object BtSair: TSpeedButton
      Left = 588
      Top = 0
      Width = 75
      Height = 34
      Flat = True
      Glyph.Data = {
        D6060000424DD606000000000000360400002800000019000000180000000100
        080000000000A0020000C30E0000C30E00000001000000000000000000007B00
        0000FF000000007B00007B7B000000FF0000FFFF0000007B7B007B7B7B00BDBD
        BD0000FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00090909090909
        0000000809090909090809090909090909090900000009090909090909090909
        0909090908080809090909090909090000000909090909090909090909090909
        0804040809090909090909000000090909090909090909090909090908060604
        0809090909090900000009090909090909090909090909090806060404080909
        0909090000000909090909090909090909090909080606040404080909090900
        0000000000000000000000000909090908060604040400000000080000000909
        0909090909090900080808080006060404040008090909000000090909090909
        090808000A0A0A0A070606040404000809090900000009090909090908000400
        0A0A0A0A0706060404040008090909000000090909090909080004000A0A0A0A
        070606040404000809090900000009090908080808040404070A0A0A07060404
        000400080909090000000909080808080804060404070A0A0706040800040008
        090909000000090400000000000406060404070A070606040404000809090900
        0000080406060606060606060604040707060604040400080909090000000804
        060B0B0B0B0B0B0B060604070706060404040008090909000000090404040404
        040406060604070A070606040404000809090900000009090808080808040606
        04070A0A070606040404000809090900000009090909090908040604070A0A0A
        0706060404040008090909000000090909090909080404000A0A0A0A07040604
        04040008090909000000090909090909080000000A0A0A0A0A07040604040008
        0909090000000909090909090909080A0A0A0A0A0A0A0A040604000809090900
        0000090909090909090908070707070707070700040400080909090000000909
        0909090909090908080808080808080808080809090909000000}
      OnClick = BtSairClick
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 196
    Width = 665
    Height = 233
    BiDiMode = bdLeftToRight
    Color = clInfoBk
    Ctl3D = False
    DataSource = DataSource1
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ParentBiDiMode = False
    ParentCtl3D = False
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'CLIENTEPROC'
        Title.Caption = 'Cliente'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ADVOGADO'
        Title.Caption = 'Advogado'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATAAC'
        Title.Caption = 'Data Acompanhamento'
        Width = 135
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'HORARIOAC'
        Title.Caption = 'Hor'#225'rio'
        Width = 44
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DESCRICAOAC'
        Title.Caption = 'Descri'#231#227'o'
        Width = 158
        Visible = True
      end>
  end
  object Panel3: TPanel
    Left = 0
    Top = -1
    Width = 663
    Height = 432
    TabOrder = 3
    Visible = False
    object Label11: TLabel
      Left = 129
      Top = 52
      Width = 176
      Height = 20
      Caption = 'Localizar N'#186' Processo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object BtOk: TSpeedButton
      Left = 512
      Top = 403
      Width = 75
      Height = 25
      Caption = 'Cancelar'
      OnClick = BtOkClick
    end
    object Panel4: TPanel
      Left = 0
      Top = 0
      Width = 663
      Height = 25
      Caption = 'Pesquisar Processos'
      Color = clSkyBlue
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Times New Roman'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object Edit1: TEdit
      Left = 312
      Top = 48
      Width = 177
      Height = 30
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Palatino Linotype'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnChange = Edit1Change
    end
    object DBGrid2: TDBGrid
      Left = 3
      Top = 101
      Width = 657
      Height = 297
      DataSource = DSourcePesq
      TabOrder = 2
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      OnDblClick = DBGrid2DblClick
      Columns = <
        item
          Expanded = False
          FieldName = 'NUMERO_PROC'
          Title.Caption = 'N'#186' Processo'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CLIENTE_PROC'
          Title.Caption = 'Cliente'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DATACAD_PROC'
          Title.Caption = 'Data'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'JUIZO_PROC'
          Title.Caption = 'Local de Tramita'#231#227'o'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ADVOGADO_PROC'
          Title.Caption = 'Advogado'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'PASTA_PROC'
          Title.Caption = 'Pasta'
          Visible = True
        end>
    end
  end
  object DataSource1: TDataSource
    DataSet = DM1.DSetAcomp
    Left = 512
    Top = 48
  end
  object DSetPesq: TIBDataSet
    Database = DM1.Base
    Transaction = DM1.Transaction
    BufferChunks = 1000
    CachedUpdates = False
    SelectSQL.Strings = (
      
        'select NUMERO_PROC, CLIENTE_PROC, DATACAD_PROC, JUIZO_PROC, ADVO' +
        'GADO_PROC, PASTA_PROC from PROCESSO')
    Left = 184
    Top = 280
    object DSetPesqNUMERO_PROC: TIBStringField
      FieldName = 'NUMERO_PROC'
      Origin = 'PROCESSO.NUMERO_PROC'
      Size = 10
    end
    object DSetPesqCLIENTE_PROC: TIBStringField
      FieldName = 'CLIENTE_PROC'
      Origin = 'PROCESSO.CLIENTE_PROC'
      Size = 30
    end
    object DSetPesqDATACAD_PROC: TDateField
      FieldName = 'DATACAD_PROC'
      Origin = 'PROCESSO.DATACAD_PROC'
    end
    object DSetPesqJUIZO_PROC: TIBStringField
      FieldName = 'JUIZO_PROC'
      Origin = 'PROCESSO.JUIZO_PROC'
      Size = 40
    end
    object DSetPesqADVOGADO_PROC: TIBStringField
      FieldName = 'ADVOGADO_PROC'
      Origin = 'PROCESSO.ADVOGADO_PROC'
      Size = 30
    end
    object DSetPesqPASTA_PROC: TIBStringField
      FieldName = 'PASTA_PROC'
      Origin = 'PROCESSO.PASTA_PROC'
      Size = 10
    end
  end
  object DSourcePesq: TDataSource
    DataSet = DSetPesq
    Left = 224
    Top = 280
  end
end
