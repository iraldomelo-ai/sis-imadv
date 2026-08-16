object FrmAdvogContrat: TFrmAdvogContrat
  Left = 67
  Top = 10
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Cadastro de Advogados Contrat'#225'rios'
  ClientHeight = 455
  ClientWidth = 722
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
    Left = 0
    Top = 37
    Width = 345
    Height = 224
    Caption = '[Dados Pessoais]'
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
      Left = 8
      Top = 56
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
      Left = 8
      Top = 96
      Width = 31
      Height = 13
      Caption = 'Email'
      FocusControl = Email
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 8
      Top = 136
      Width = 65
      Height = 13
      Caption = 'Data Nasc.'
      FocusControl = DataNasc
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 8
      Top = 176
      Width = 66
      Height = 13
      Caption = 'Home Page'
      FocusControl = HomePage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Codigo: TDBEdit
      Left = 8
      Top = 32
      Width = 72
      Height = 21
      DataField = 'CODADVCONT'
      DataSource = DataSource1
      TabOrder = 0
    end
    object Nome: TDBEdit
      Left = 8
      Top = 72
      Width = 331
      Height = 21
      DataField = 'NOMEADVCONT'
      DataSource = DataSource1
      TabOrder = 1
    end
    object Email: TDBEdit
      Left = 8
      Top = 112
      Width = 332
      Height = 21
      DataField = 'EMAIADVCONT'
      DataSource = DataSource1
      TabOrder = 2
    end
    object DataNasc: TDBEdit
      Left = 8
      Top = 152
      Width = 88
      Height = 21
      DataField = 'DATANASCADVCONT'
      DataSource = DataSource1
      TabOrder = 3
    end
    object HomePage: TDBEdit
      Left = 8
      Top = 192
      Width = 332
      Height = 21
      DataField = 'HOMEPAGEADVCONT'
      DataSource = DataSource1
      TabOrder = 4
    end
  end
  object GroupBox2: TGroupBox
    Left = 346
    Top = 37
    Width = 378
    Height = 224
    Caption = '[Endere'#231'o]'
    Enabled = False
    TabOrder = 1
    object Label6: TLabel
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
    object Label7: TLabel
      Left = 315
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
    object Label8: TLabel
      Left = 8
      Top = 54
      Width = 76
      Height = 13
      Caption = 'Complemento'
      FocusControl = complemento
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label9: TLabel
      Left = 8
      Top = 94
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
    object Label10: TLabel
      Left = 8
      Top = 133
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
    object Label11: TLabel
      Left = 345
      Top = 133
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
    object Label12: TLabel
      Left = 8
      Top = 172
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
    object Rua: TDBEdit
      Left = 8
      Top = 32
      Width = 304
      Height = 21
      DataField = 'ENDADVCONT'
      DataSource = DataSource1
      TabOrder = 0
    end
    object Numero: TDBEdit
      Left = 315
      Top = 32
      Width = 60
      Height = 21
      DataField = 'NUMEROADVCONT'
      DataSource = DataSource1
      TabOrder = 1
    end
    object complemento: TDBEdit
      Left = 8
      Top = 70
      Width = 366
      Height = 21
      DataField = 'COMPLEADVCONT'
      DataSource = DataSource1
      TabOrder = 2
    end
    object Bairro: TDBEdit
      Left = 8
      Top = 110
      Width = 366
      Height = 21
      DataField = 'BAIRROADVCONT'
      DataSource = DataSource1
      TabOrder = 3
    end
    object Cidade: TDBEdit
      Left = 8
      Top = 149
      Width = 334
      Height = 21
      DataField = 'CIDADEADVCONT'
      DataSource = DataSource1
      TabOrder = 4
    end
    object UF: TDBEdit
      Left = 345
      Top = 149
      Width = 30
      Height = 21
      DataField = 'UFADVCONT'
      DataSource = DataSource1
      TabOrder = 5
    end
    object Cep: TDBEdit
      Left = 8
      Top = 188
      Width = 121
      Height = 21
      DataField = 'CEPADVCONT'
      DataSource = DataSource1
      TabOrder = 6
    end
  end
  object GroupBox3: TGroupBox
    Left = 0
    Top = 261
    Width = 724
    Height = 196
    Caption = 'Outros Dados'
    Enabled = False
    TabOrder = 2
    object Label13: TLabel
      Left = 8
      Top = 24
      Width = 51
      Height = 13
      Caption = 'Telefone'
      FocusControl = Telefone
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label14: TLabel
      Left = 136
      Top = 24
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
    object Label16: TLabel
      Left = 264
      Top = 25
      Width = 44
      Height = 13
      Caption = 'N'#186' OAB'
      FocusControl = DBEdit4
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label17: TLabel
      Left = 8
      Top = 63
      Width = 89
      Height = 13
      Caption = 'Valor Honor'#225'rio'
      FocusControl = Honorario
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label18: TLabel
      Left = 145
      Top = 63
      Width = 40
      Height = 13
      Caption = 'Sal'#225'rio'
      FocusControl = Salario
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label19: TLabel
      Left = 485
      Top = 25
      Width = 85
      Height = 13
      Caption = 'Data Admiss'#227'o'
      FocusControl = DataAdmissao
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label20: TLabel
      Left = 605
      Top = 25
      Width = 86
      Height = 13
      Caption = 'Data Demiss'#227'o'
      FocusControl = DataDemissao
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label21: TLabel
      Left = 284
      Top = 63
      Width = 80
      Height = 13
      Caption = 'Especialidade'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label22: TLabel
      Left = 8
      Top = 102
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
    object Label23: TLabel
      Left = 132
      Top = 102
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
    object Label24: TLabel
      Left = 277
      Top = 102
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
    object Label25: TLabel
      Left = 427
      Top = 102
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
    object Label15: TLabel
      Left = 7
      Top = 143
      Width = 23
      Height = 13
      Caption = 'Obs'
      FocusControl = Obs
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Telefone: TDBEdit
      Left = 8
      Top = 40
      Width = 125
      Height = 21
      DataField = 'TELADVCONT'
      DataSource = DataSource1
      TabOrder = 0
    end
    object Celular: TDBEdit
      Left = 136
      Top = 40
      Width = 125
      Height = 21
      DataField = 'TELCELUADVCONT'
      DataSource = DataSource1
      TabOrder = 1
    end
    object DBEdit4: TDBEdit
      Left = 264
      Top = 41
      Width = 216
      Height = 21
      DataField = 'OABADVCONT'
      DataSource = DataSource1
      TabOrder = 2
    end
    object Honorario: TDBEdit
      Left = 8
      Top = 79
      Width = 134
      Height = 21
      DataField = 'VLRHONORAADVCONT'
      DataSource = DataSource1
      TabOrder = 5
    end
    object Salario: TDBEdit
      Left = 145
      Top = 79
      Width = 134
      Height = 21
      DataField = 'SALARIOADVCONT'
      DataSource = DataSource1
      TabOrder = 6
    end
    object DataAdmissao: TDBEdit
      Left = 485
      Top = 41
      Width = 116
      Height = 21
      DataField = 'DATADMIADVCONT'
      DataSource = DataSource1
      TabOrder = 3
    end
    object DataDemissao: TDBEdit
      Left = 605
      Top = 41
      Width = 116
      Height = 21
      DataField = 'DATDEMIADVCONT'
      DataSource = DataSource1
      TabOrder = 4
    end
    object RG: TDBEdit
      Left = 8
      Top = 118
      Width = 121
      Height = 21
      DataField = 'RGADVCONT'
      DataSource = DataSource1
      TabOrder = 8
    end
    object CPF: TDBEdit
      Left = 132
      Top = 118
      Width = 142
      Height = 21
      DataField = 'CPFADVCONT'
      DataSource = DataSource1
      TabOrder = 9
    end
    object CTPS: TDBEdit
      Left = 277
      Top = 118
      Width = 147
      Height = 21
      DataField = 'CTPSADVCONT'
      DataSource = DataSource1
      TabOrder = 10
    end
    object Serie: TDBEdit
      Left = 427
      Top = 118
      Width = 134
      Height = 21
      DataField = 'SERIEADVCONT'
      DataSource = DataSource1
      TabOrder = 11
    end
    object Obs: TDBMemo
      Left = 7
      Top = 159
      Width = 553
      Height = 30
      DataField = 'OBSADVCONT'
      DataSource = DataSource1
      TabOrder = 12
    end
    object DBLookupComboBox1: TDBLookupComboBox
      Left = 285
      Top = 79
      Width = 436
      Height = 21
      DataField = 'ESPECIAADVCONT'
      DataSource = DataSource1
      KeyField = 'DESCRI_ESPECADVOG'
      ListField = 'DESCRI_ESPECADVOG'
      ListSource = DSourceEspecAdv
      TabOrder = 7
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 722
    Height = 37
    Align = alTop
    TabOrder = 3
    object BtNovo: TSpeedButton
      Left = 1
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
      Left = 79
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
      Left = 157
      Top = 0
      Width = 75
      Height = 34
      Caption = 'Salvar'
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
      Left = 235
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
      Left = 313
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
    object BtAnterior: TSpeedButton
      Left = 391
      Top = 0
      Width = 75
      Height = 34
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
      Left = 469
      Top = 0
      Width = 75
      Height = 34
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
      Left = 638
      Top = 0
      Width = 85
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
  object DataSource1: TDataSource
    DataSet = DM1.DSetCadAdvogCont
    Left = 232
    Top = 64
  end
  object DSetEspecAdv: TIBDataSet
    Database = DM1.Base
    Transaction = DM1.Transaction
    BufferChunks = 1000
    CachedUpdates = False
    SelectSQL.Strings = (
      'select * from ESPECADVOG')
    Left = 576
    Top = 380
  end
  object DSourceEspecAdv: TDataSource
    DataSet = DSetEspecAdv
    Left = 608
    Top = 380
  end
end
