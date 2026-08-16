object FrmCliente: TFrmCliente
  Left = 46
  Top = 26
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Cadastro de Clientes'
  ClientHeight = 464
  ClientWidth = 734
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
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 749
    Height = 37
    TabOrder = 0
    object BtNovo: TSpeedButton
      Left = -1
      Top = 1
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
      Left = 78
      Top = 0
      Width = 75
      Height = 35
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
      Left = 157
      Top = 0
      Width = 75
      Height = 35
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
      Left = 236
      Top = 0
      Width = 75
      Height = 35
      Caption = 'Cancelar'
      Enabled = False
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
      Left = 315
      Top = 0
      Width = 75
      Height = 35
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
    object BtAnterior: TSpeedButton
      Left = 394
      Top = 0
      Width = 75
      Height = 35
      Flat = True
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333FF3333333333333744333333333333F773333333333337
        44473333333333F777F3333333333744444333333333F7733733333333374444
        4433333333F77333733333333744444447333333F7733337F333333744444444
        433333F77333333733333744444444443333377FFFFFFF7FFFFF999999999999
        9999733777777777777333CCCCCCCCCC33333773FF333373F3333333CCCCCCCC
        C333333773FF3337F333333333CCCCCCC33333333773FF373F3333333333CCCC
        CC333333333773FF73F33333333333CCCCC3333333333773F7F3333333333333
        CCC333333333333777FF33333333333333CC3333333333333773}
      NumGlyphs = 2
      OnClick = BtAnteriorClick
    end
    object BtProximo: TSpeedButton
      Left = 473
      Top = 0
      Width = 75
      Height = 35
      Flat = True
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33333FF3333333333333447333333333333377FFF33333333333744473333333
        333337773FF3333333333444447333333333373F773FF3333333334444447333
        33333373F3773FF3333333744444447333333337F333773FF333333444444444
        733333373F3333773FF333334444444444733FFF7FFFFFFF77FF999999999999
        999977777777777733773333CCCCCCCCCC3333337333333F7733333CCCCCCCCC
        33333337F3333F773333333CCCCCCC3333333337333F7733333333CCCCCC3333
        333333733F77333333333CCCCC333333333337FF7733333333333CCC33333333
        33333777333333333333CC333333333333337733333333333333}
      NumGlyphs = 2
      OnClick = BtProximoClick
    end
    object BtSair: TSpeedButton
      Left = 648
      Top = 0
      Width = 86
      Height = 35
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
  object GroupBox1: TGroupBox
    Left = 0
    Top = 36
    Width = 369
    Height = 221
    Caption = '[Dados Pessoais]'
    Enabled = False
    TabOrder = 1
    object Label1: TLabel
      Left = 6
      Top = 19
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
      Left = 78
      Top = 19
      Width = 33
      Height = 13
      Caption = 'Nome'
      FocusControl = Nome
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 6
      Top = 60
      Width = 51
      Height = 13
      Caption = 'Cadastro'
      FocusControl = Cadastro
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 86
      Top = 60
      Width = 84
      Height = 13
      Caption = 'Conhecido Por'
      FocusControl = Conhecido
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 6
      Top = 99
      Width = 35
      Height = 13
      Caption = 'Email '
      FocusControl = Email
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label6: TLabel
      Left = 166
      Top = 99
      Width = 82
      Height = 13
      Caption = 'Nacionalidade'
      FocusControl = Nacionalidade
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 6
      Top = 138
      Width = 29
      Height = 13
      Caption = 'Sexo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label8: TLabel
      Left = 118
      Top = 138
      Width = 68
      Height = 13
      Caption = 'Estado Civil'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label9: TLabel
      Left = 6
      Top = 176
      Width = 53
      Height = 13
      Caption = 'Profiss'#227'o'
      FocusControl = Profissao
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label10: TLabel
      Left = 269
      Top = 176
      Width = 65
      Height = 13
      Caption = 'Data Nasc.'
      FocusControl = Datanasc
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Codigo: TDBEdit
      Left = 6
      Top = 35
      Width = 69
      Height = 21
      DataField = 'COD_CLI'
      DataSource = DataSource1
      TabOrder = 0
    end
    object Nome: TDBEdit
      Left = 78
      Top = 35
      Width = 286
      Height = 21
      DataField = 'NOME_CLI'
      DataSource = DataSource1
      TabOrder = 1
    end
    object Cadastro: TDBEdit
      Left = 6
      Top = 76
      Width = 77
      Height = 21
      DataField = 'DATACAD_CLI'
      DataSource = DataSource1
      TabOrder = 2
    end
    object Conhecido: TDBEdit
      Left = 86
      Top = 76
      Width = 277
      Height = 21
      DataField = 'CONHEPOR_CLI'
      DataSource = DataSource1
      TabOrder = 3
    end
    object Email: TDBEdit
      Left = 6
      Top = 115
      Width = 157
      Height = 21
      DataField = 'EMAIL_CLI'
      DataSource = DataSource1
      TabOrder = 4
    end
    object Nacionalidade: TDBEdit
      Left = 166
      Top = 115
      Width = 198
      Height = 21
      DataField = 'NASCIONAL_CLI'
      DataSource = DataSource1
      TabOrder = 5
    end
    object Profissao: TDBEdit
      Left = 6
      Top = 192
      Width = 260
      Height = 21
      DataField = 'PROF_CLI'
      DataSource = DataSource1
      TabOrder = 8
    end
    object Datanasc: TDBEdit
      Left = 269
      Top = 192
      Width = 95
      Height = 21
      DataField = 'DATNASC_CLI'
      DataSource = DataSource1
      TabOrder = 9
    end
    object DBComboBox1: TDBComboBox
      Left = 6
      Top = 154
      Width = 109
      Height = 21
      DataField = 'SEXO_CLI'
      DataSource = DataSource1
      ItemHeight = 13
      Items.Strings = (
        'Masculino'
        'Feminino')
      TabOrder = 6
    end
    object DBComboBox2: TDBComboBox
      Left = 119
      Top = 153
      Width = 246
      Height = 21
      DataField = 'ESTCIVIL_CLI'
      DataSource = DataSource1
      ItemHeight = 13
      Items.Strings = (
        'Casado(A)'
        'Solteiro(A)')
      TabOrder = 7
    end
  end
  object GroupBox2: TGroupBox
    Left = 0
    Top = 258
    Width = 369
    Height = 151
    Caption = '[Contato]'
    Enabled = False
    TabOrder = 2
    object Label11: TLabel
      Left = 7
      Top = 19
      Width = 88
      Height = 13
      Caption = 'Fone Comercial'
      FocusControl = FoneComercial
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label12: TLabel
      Left = 250
      Top = 19
      Width = 36
      Height = 13
      Caption = 'Ramal'
      FocusControl = Ramal
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label13: TLabel
      Left = 131
      Top = 19
      Width = 21
      Height = 13
      Caption = 'Fax'
      FocusControl = Fax
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label14: TLabel
      Left = 7
      Top = 59
      Width = 87
      Height = 13
      Caption = 'Fone Particular'
      FocusControl = FonePart
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label15: TLabel
      Left = 7
      Top = 99
      Width = 40
      Height = 13
      Caption = 'Celular'
      FocusControl = Celular
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object FoneComercial: TDBEdit
      Left = 7
      Top = 35
      Width = 121
      Height = 21
      DataField = 'TELEFCOMERC_CLI'
      DataSource = DataSource1
      TabOrder = 0
    end
    object Ramal: TDBEdit
      Left = 250
      Top = 35
      Width = 69
      Height = 21
      DataField = 'RAMALCOMERC_CLI'
      DataSource = DataSource1
      TabOrder = 2
    end
    object Fax: TDBEdit
      Left = 131
      Top = 35
      Width = 116
      Height = 21
      DataField = 'FAXCOMERC_CLI'
      DataSource = DataSource1
      TabOrder = 1
    end
    object FonePart: TDBEdit
      Left = 7
      Top = 75
      Width = 173
      Height = 21
      DataField = 'TELEF_CLI'
      DataSource = DataSource1
      TabOrder = 3
    end
    object Celular: TDBEdit
      Left = 7
      Top = 115
      Width = 173
      Height = 21
      DataField = 'CELU_CLI'
      DataSource = DataSource1
      TabOrder = 4
    end
  end
  object GroupBox6: TGroupBox
    Left = 0
    Top = 410
    Width = 369
    Height = 53
    Caption = '[OBS]'
    Enabled = False
    TabOrder = 3
    object Obs: TDBMemo
      Left = 4
      Top = 17
      Width = 358
      Height = 29
      DataField = 'OBS_CLI'
      DataSource = DataSource1
      TabOrder = 0
    end
  end
  object GroupBox3: TGroupBox
    Left = 371
    Top = 36
    Width = 364
    Height = 139
    Caption = '[Identifica'#231#227'o]'
    Enabled = False
    TabOrder = 4
    object Label16: TLabel
      Left = 8
      Top = 17
      Width = 19
      Height = 13
      Caption = 'RG'
      FocusControl = RG
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label17: TLabel
      Left = 173
      Top = 17
      Width = 24
      Height = 13
      Caption = 'CPF'
      FocusControl = CPF
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label18: TLabel
      Left = 8
      Top = 56
      Width = 33
      Height = 13
      Caption = 'CTPS'
      FocusControl = CTPS
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label19: TLabel
      Left = 188
      Top = 56
      Width = 30
      Height = 13
      Caption = 'S'#233'rie'
      FocusControl = Serie
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label20: TLabel
      Left = 8
      Top = 95
      Width = 21
      Height = 13
      Caption = 'PIS'
      FocusControl = Pis
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object RG: TDBEdit
      Left = 8
      Top = 33
      Width = 161
      Height = 21
      DataField = 'RG_CLI'
      DataSource = DataSource1
      TabOrder = 0
    end
    object CPF: TDBEdit
      Left = 173
      Top = 33
      Width = 186
      Height = 21
      DataField = 'CPF_CLI'
      DataSource = DataSource1
      TabOrder = 1
    end
    object CTPS: TDBEdit
      Left = 8
      Top = 72
      Width = 177
      Height = 21
      DataField = 'CTPS_CLI'
      DataSource = DataSource1
      TabOrder = 2
    end
    object Serie: TDBEdit
      Left = 188
      Top = 72
      Width = 170
      Height = 21
      DataField = 'SERIE_CLI'
      DataSource = DataSource1
      TabOrder = 3
    end
    object Pis: TDBEdit
      Left = 8
      Top = 111
      Width = 349
      Height = 21
      DataField = 'PIS_CLI'
      DataSource = DataSource1
      TabOrder = 4
    end
  end
  object GroupBox4: TGroupBox
    Left = 371
    Top = 176
    Width = 364
    Height = 179
    Caption = '[Endere'#231'o]'
    Enabled = False
    TabOrder = 5
    object Label21: TLabel
      Left = 8
      Top = 16
      Width = 24
      Height = 13
      Caption = 'Rua'
      FocusControl = Rua
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label22: TLabel
      Left = 290
      Top = 16
      Width = 44
      Height = 13
      Caption = 'N'#250'mero'
      FocusControl = Numero
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label23: TLabel
      Left = 8
      Top = 96
      Width = 40
      Height = 13
      Caption = 'Cidade'
      FocusControl = Cidade
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label24: TLabel
      Left = 192
      Top = 96
      Width = 17
      Height = 13
      Caption = 'UF'
      FocusControl = UF
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label25: TLabel
      Left = 225
      Top = 96
      Width = 25
      Height = 13
      Caption = 'CEP'
      FocusControl = Cep
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label26: TLabel
      Left = 8
      Top = 54
      Width = 34
      Height = 13
      Caption = 'Bairro'
      FocusControl = Bairro
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label27: TLabel
      Left = 8
      Top = 135
      Width = 76
      Height = 13
      Caption = 'Complemento'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Rua: TDBEdit
      Left = 8
      Top = 32
      Width = 278
      Height = 21
      DataField = 'END_CLI'
      DataSource = DataSource1
      TabOrder = 0
    end
    object Numero: TDBEdit
      Left = 290
      Top = 32
      Width = 69
      Height = 21
      DataField = 'NUMERO_CLI'
      DataSource = DataSource1
      TabOrder = 1
    end
    object Cidade: TDBEdit
      Left = 8
      Top = 112
      Width = 181
      Height = 21
      DataField = 'CIDADE_CLI'
      DataSource = DataSource1
      TabOrder = 3
    end
    object UF: TDBEdit
      Left = 192
      Top = 112
      Width = 30
      Height = 21
      DataField = 'UF_CLI'
      DataSource = DataSource1
      TabOrder = 4
    end
    object Cep: TDBEdit
      Left = 225
      Top = 112
      Width = 134
      Height = 21
      DataField = 'CEP_CLI'
      DataSource = DataSource1
      TabOrder = 5
    end
    object Bairro: TDBEdit
      Left = 8
      Top = 70
      Width = 351
      Height = 21
      DataField = 'BAIRRO_CLI'
      DataSource = DataSource1
      TabOrder = 2
    end
    object complemento: TDBEdit
      Left = 9
      Top = 150
      Width = 350
      Height = 21
      DataField = 'COMPLE_CLI'
      DataSource = DataSource1
      TabOrder = 6
    end
  end
  object GroupBox5: TGroupBox
    Left = 370
    Top = 358
    Width = 365
    Height = 105
    Caption = '[Jur'#237'dico]'
    Enabled = False
    TabOrder = 6
    object Label28: TLabel
      Left = 8
      Top = 16
      Width = 76
      Height = 13
      Caption = 'Raz'#227'o Social'
      FocusControl = Razao
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label29: TLabel
      Left = 187
      Top = 16
      Width = 85
      Height = 13
      Caption = 'Nome Fantasia'
      FocusControl = NomeFantasia
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label30: TLabel
      Left = 8
      Top = 56
      Width = 32
      Height = 13
      Caption = 'CNPJ'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label31: TLabel
      Left = 175
      Top = 56
      Width = 106
      Height = 13
      Caption = 'Inscri'#231#227'o Estadual'
      FocusControl = InscEst
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Razao: TDBEdit
      Left = 8
      Top = 32
      Width = 175
      Height = 21
      DataField = 'RAZSOC_CLI'
      DataSource = DataSource1
      TabOrder = 0
    end
    object NomeFantasia: TDBEdit
      Left = 187
      Top = 32
      Width = 172
      Height = 21
      DataField = 'NOMEFANT_CLI'
      DataSource = DataSource1
      TabOrder = 1
    end
    object InscEst: TDBEdit
      Left = 175
      Top = 72
      Width = 184
      Height = 21
      DataField = 'INSCEST_CLI'
      DataSource = DataSource1
      TabOrder = 3
    end
    object cnpj: TDBEdit
      Left = 8
      Top = 72
      Width = 163
      Height = 21
      DataField = 'CNPJ_CLI'
      DataSource = DataSource1
      TabOrder = 2
    end
  end
  object DataSource1: TDataSource
    DataSet = DM1.DSetClient
    Left = 296
    Top = 360
  end
end
