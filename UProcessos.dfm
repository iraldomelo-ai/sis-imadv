object FrmProcessos: TFrmProcessos
  Left = 43
  Top = 52
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Lan'#231'amento de Processos '
  ClientHeight = 350
  ClientWidth = 732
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
    Top = 31
    Width = 734
    Height = 319
    Color = clBtnFace
    Enabled = False
    ParentColor = False
    TabOrder = 1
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
      Left = 93
      Top = 16
      Width = 71
      Height = 13
      Caption = 'N'#186' Processo'
      FocusControl = Nprocesso
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 231
      Top = 16
      Width = 51
      Height = 13
      Caption = 'N'#186' Pasta'
      FocusControl = Npasta
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 368
      Top = 16
      Width = 80
      Height = 13
      Caption = 'Data Inclus'#227'o'
      FocusControl = DataInclusao
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 506
      Top = 16
      Width = 51
      Height = 13
      Caption = 'Situa'#231#227'o'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label6: TLabel
      Left = 8
      Top = 56
      Width = 30
      Height = 13
      Caption = 'Valor'
      FocusControl = Valor
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 117
      Top = 56
      Width = 26
      Height = 13
      Caption = 'Tipo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label8: TLabel
      Left = 254
      Top = 56
      Width = 59
      Height = 13
      Caption = 'Tipo A'#231#227'o'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label9: TLabel
      Left = 469
      Top = 56
      Width = 132
      Height = 13
      Caption = 'Advogado do Processo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label10: TLabel
      Left = 204
      Top = 95
      Width = 30
      Height = 13
      Caption = 'R'#233'us'
      FocusControl = Reus
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label11: TLabel
      Left = 8
      Top = 137
      Width = 44
      Height = 13
      Caption = 'Autores'
      FocusControl = Autores
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label12: TLabel
      Left = 469
      Top = 136
      Width = 32
      Height = 13
      Caption = 'Ju'#237'zo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label13: TLabel
      Left = 8
      Top = 178
      Width = 45
      Height = 13
      Caption = 'Cart'#243'rio'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label14: TLabel
      Left = 221
      Top = 178
      Width = 40
      Height = 13
      Caption = 'Cliente'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label15: TLabel
      Left = 461
      Top = 178
      Width = 70
      Height = 13
      Caption = 'Testemunha'
      FocusControl = Testemunha
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label16: TLabel
      Left = 8
      Top = 218
      Width = 97
      Height = 13
      Caption = 'Parte Contrat'#225'ria'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label17: TLabel
      Left = 8
      Top = 258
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
    object Label18: TLabel
      Left = 8
      Top = 95
      Width = 124
      Height = 13
      Caption = 'Advogado Contrat'#225'rio'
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
      Width = 81
      Height = 21
      DataField = 'COD_PROC'
      DataSource = DataSource1
      TabOrder = 0
    end
    object Nprocesso: TDBEdit
      Left = 93
      Top = 32
      Width = 134
      Height = 21
      DataField = 'NUMERO_PROC'
      DataSource = DataSource1
      TabOrder = 1
    end
    object Npasta: TDBEdit
      Left = 231
      Top = 32
      Width = 134
      Height = 21
      DataField = 'PASTA_PROC'
      DataSource = DataSource1
      TabOrder = 2
    end
    object DataInclusao: TDBEdit
      Left = 368
      Top = 32
      Width = 134
      Height = 21
      DataField = 'DATACAD_PROC'
      DataSource = DataSource1
      TabOrder = 3
    end
    object Valor: TDBEdit
      Left = 8
      Top = 72
      Width = 105
      Height = 21
      DataField = 'VALOR_PROC'
      DataSource = DataSource1
      TabOrder = 4
    end
    object Reus: TDBEdit
      Left = 204
      Top = 111
      Width = 525
      Height = 21
      DataField = 'REUS_PROC'
      DataSource = DataSource1
      TabOrder = 5
    end
    object Autores: TDBEdit
      Left = 8
      Top = 153
      Width = 457
      Height = 21
      DataField = 'AUTORES_PROC'
      DataSource = DataSource1
      TabOrder = 6
    end
    object Testemunha: TDBEdit
      Left = 461
      Top = 194
      Width = 268
      Height = 21
      DataField = 'TESTEMUNHA_PROC'
      DataSource = DataSource1
      TabOrder = 7
    end
    object Obs: TDBMemo
      Left = 8
      Top = 274
      Width = 721
      Height = 31
      DataField = 'OBS_PROC'
      DataSource = DataSource1
      TabOrder = 8
    end
    object ComboBoxSituacao: TDBComboBox
      Left = 507
      Top = 32
      Width = 222
      Height = 21
      DataField = 'SITUACAO_PROC'
      DataSource = DataSource1
      ItemHeight = 13
      Items.Strings = (
        'Aberto'
        'Encerrado')
      TabOrder = 9
    end
    object ComboBoxTipo: TDBComboBox
      Left = 117
      Top = 72
      Width = 134
      Height = 21
      DataField = 'TIPO_PROC'
      DataSource = DataSource1
      ItemHeight = 13
      Items.Strings = (
        'Autor'
        'R'#233'u')
      TabOrder = 10
    end
    object LookupComboTipoAcao: TDBLookupComboBox
      Left = 254
      Top = 72
      Width = 212
      Height = 21
      DataField = 'TIPOACAO_PROC'
      DataSource = DataSource1
      KeyField = 'DESC_ACAO'
      ListField = 'DESC_ACAO'
      ListSource = DSourceTipoAcao
      TabOrder = 11
    end
    object LookupComboAdvProcesso: TDBLookupComboBox
      Left = 471
      Top = 72
      Width = 258
      Height = 21
      DataField = 'ADVOGADO_PROC'
      DataSource = DataSource1
      KeyField = 'NOME_ADV'
      ListField = 'NOME_ADV'
      ListSource = DSourceAdvProcesso
      TabOrder = 12
    end
    object LookupComboAdvContrat: TDBLookupComboBox
      Left = 8
      Top = 111
      Width = 193
      Height = 21
      DataField = 'ADVOGADOCONT'
      DataSource = DataSource1
      KeyField = 'NOMEADVCONT'
      ListField = 'NOMEADVCONT'
      ListSource = DSourceAdvcontrat
      TabOrder = 13
    end
    object LookupComboJuizo: TDBLookupComboBox
      Left = 469
      Top = 152
      Width = 259
      Height = 21
      DataField = 'JUIZO_PROC'
      DataSource = DataSource1
      KeyField = 'DESC_JUIZO'
      ListField = 'DESC_JUIZO'
      ListSource = DSourceJuizo
      TabOrder = 14
    end
    object LookupComboCartorio: TDBLookupComboBox
      Left = 8
      Top = 194
      Width = 209
      Height = 21
      DataField = 'CARTORIO_PROC'
      DataSource = DataSource1
      KeyField = 'DESCRI_CART'
      ListField = 'DESCRI_CART'
      ListSource = DSourceCartorio
      TabOrder = 15
    end
    object LookupComboCliente: TDBLookupComboBox
      Left = 221
      Top = 194
      Width = 237
      Height = 21
      DataField = 'CLIENTE_PROC'
      DataSource = DataSource1
      KeyField = 'NOME_CLI'
      ListField = 'NOME_CLI'
      ListSource = DSourceCliente
      TabOrder = 16
    end
    object LookupComboPContrat: TDBLookupComboBox
      Left = 8
      Top = 233
      Width = 393
      Height = 21
      DataField = 'PARTCONTRAT_PROC'
      DataSource = DataSource1
      KeyField = 'NOME_CONTRA'
      ListField = 'NOME_CONTRA'
      ListSource = DSourcePContrat
      TabOrder = 17
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 732
    Height = 37
    Align = alCustom
    TabOrder = 0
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
      Left = 80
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
      Left = 159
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
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
        555555555555555555555555555555555555555555FF55555555555559055555
        55555555577FF5555555555599905555555555557777F5555555555599905555
        555555557777FF5555555559999905555555555777777F555555559999990555
        5555557777777FF5555557990599905555555777757777F55555790555599055
        55557775555777FF5555555555599905555555555557777F5555555555559905
        555555555555777FF5555555555559905555555555555777FF55555555555579
        05555555555555777FF5555555555557905555555555555777FF555555555555
        5990555555555555577755555555555555555555555555555555}
      NumGlyphs = 2
      OnClick = BtSalvarClick
    end
    object BtCancelar: TSpeedButton
      Left = 238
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
      Left = 316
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
      Left = 395
      Top = 0
      Width = 75
      Height = 34
      Flat = True
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333FF3333333333333003333333333333F77F33333333333009033
        333333333F7737F333333333009990333333333F773337FFFFFF330099999000
        00003F773333377777770099999999999990773FF33333FFFFF7330099999000
        000033773FF33777777733330099903333333333773FF7F33333333333009033
        33333333337737F3333333333333003333333333333377333333333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333}
      NumGlyphs = 2
      OnClick = BtAnteriorClick
    end
    object BtProximo: TSpeedButton
      Left = 474
      Top = 0
      Width = 75
      Height = 34
      Flat = True
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333FF3333333333333003333
        3333333333773FF3333333333309003333333333337F773FF333333333099900
        33333FFFFF7F33773FF30000000999990033777777733333773F099999999999
        99007FFFFFFF33333F7700000009999900337777777F333F7733333333099900
        33333333337F3F77333333333309003333333333337F77333333333333003333
        3333333333773333333333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333}
      NumGlyphs = 2
      OnClick = BtProximoClick
    end
    object BtSair: TSpeedButton
      Left = 657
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
  object DataSource1: TDataSource
    DataSet = DM1.DSetProcesso
    Left = 376
    Top = 168
  end
  object DSetTipoAcao: TIBDataSet
    Database = DM1.Base
    Transaction = DM1.Transaction
    BufferChunks = 1000
    CachedUpdates = False
    SelectSQL.Strings = (
      'select * from ACAO')
    Left = 38
    Top = 307
    object DSetTipoAcaoCOD_ACAO: TIntegerField
      FieldName = 'COD_ACAO'
      Origin = 'ACAO.COD_ACAO'
      Required = True
    end
    object DSetTipoAcaoDESC_ACAO: TIBStringField
      FieldName = 'DESC_ACAO'
      Origin = 'ACAO.DESC_ACAO'
      Size = 40
    end
  end
  object DSourceTipoAcao: TDataSource
    DataSet = DSetTipoAcao
    Left = 70
    Top = 307
  end
  object DSourceAdvProcesso: TDataSource
    DataSet = DSetAdvProcesso
    Left = 135
    Top = 307
  end
  object DSetAdvProcesso: TIBDataSet
    Database = DM1.Base
    Transaction = DM1.Transaction
    BufferChunks = 1000
    CachedUpdates = False
    SelectSQL.Strings = (
      'select * from ADVOGADO')
    Left = 104
    Top = 307
    object DSetAdvProcessoCOD_ADV: TIntegerField
      FieldName = 'COD_ADV'
      Origin = 'ADVOGADO.COD_ADV'
      Required = True
    end
    object DSetAdvProcessoNOME_ADV: TIBStringField
      FieldName = 'NOME_ADV'
      Origin = 'ADVOGADO.NOME_ADV'
      Size = 40
    end
    object DSetAdvProcessoEMAI_ADV: TIBStringField
      FieldName = 'EMAI_ADV'
      Origin = 'ADVOGADO.EMAI_ADV'
      Size = 30
    end
    object DSetAdvProcessoDATANASC_ADV: TDateField
      FieldName = 'DATANASC_ADV'
      Origin = 'ADVOGADO.DATANASC_ADV'
    end
    object DSetAdvProcessoEND_ADV: TIBStringField
      FieldName = 'END_ADV'
      Origin = 'ADVOGADO.END_ADV'
      Size = 40
    end
    object DSetAdvProcessoNUMERO_ADV: TIBStringField
      FieldName = 'NUMERO_ADV'
      Origin = 'ADVOGADO.NUMERO_ADV'
      Size = 5
    end
    object DSetAdvProcessoCOMPLE_ADV: TIBStringField
      FieldName = 'COMPLE_ADV'
      Origin = 'ADVOGADO.COMPLE_ADV'
      Size = 30
    end
    object DSetAdvProcessoBAIRRO_ADV: TIBStringField
      FieldName = 'BAIRRO_ADV'
      Origin = 'ADVOGADO.BAIRRO_ADV'
      Size = 30
    end
    object DSetAdvProcessoCIDADE_ADV: TIBStringField
      FieldName = 'CIDADE_ADV'
      Origin = 'ADVOGADO.CIDADE_ADV'
      Size = 30
    end
    object DSetAdvProcessoUF_ADV: TIBStringField
      FieldName = 'UF_ADV'
      Origin = 'ADVOGADO.UF_ADV'
      Size = 2
    end
    object DSetAdvProcessoCEP_ADV: TIBStringField
      FieldName = 'CEP_ADV'
      Origin = 'ADVOGADO.CEP_ADV'
      Size = 9
    end
    object DSetAdvProcessoTEL_ADV: TIBStringField
      FieldName = 'TEL_ADV'
      Origin = 'ADVOGADO.TEL_ADV'
      Size = 13
    end
    object DSetAdvProcessoTELCELU_ADV: TIBStringField
      FieldName = 'TELCELU_ADV'
      Origin = 'ADVOGADO.TELCELU_ADV'
      Size = 13
    end
    object DSetAdvProcessoHOMEPAGE_ADV: TIBStringField
      FieldName = 'HOMEPAGE_ADV'
      Origin = 'ADVOGADO.HOMEPAGE_ADV'
      Size = 40
    end
    object DSetAdvProcessoOAB_ADV: TIBStringField
      FieldName = 'OAB_ADV'
      Origin = 'ADVOGADO.OAB_ADV'
      Size = 10
    end
    object DSetAdvProcessoVLRHONORA_ADV: TFloatField
      FieldName = 'VLRHONORA_ADV'
      Origin = 'ADVOGADO.VLRHONORA_ADV'
    end
    object DSetAdvProcessoSALARIO_ADV: TFloatField
      FieldName = 'SALARIO_ADV'
      Origin = 'ADVOGADO.SALARIO_ADV'
    end
    object DSetAdvProcessoDATADMI_ADV: TDateField
      FieldName = 'DATADMI_ADV'
      Origin = 'ADVOGADO.DATADMI_ADV'
    end
    object DSetAdvProcessoDATDEMI_ADV: TDateField
      FieldName = 'DATDEMI_ADV'
      Origin = 'ADVOGADO.DATDEMI_ADV'
    end
    object DSetAdvProcessoESPECIA_ADV: TIBStringField
      FieldName = 'ESPECIA_ADV'
      Origin = 'ADVOGADO.ESPECIA_ADV'
      Size = 30
    end
    object DSetAdvProcessoRG_ADV: TIBStringField
      FieldName = 'RG_ADV'
      Origin = 'ADVOGADO.RG_ADV'
      Size = 10
    end
    object DSetAdvProcessoCPF_ADV: TIBStringField
      FieldName = 'CPF_ADV'
      Origin = 'ADVOGADO.CPF_ADV'
      Size = 14
    end
    object DSetAdvProcessoCTPS_ADV: TIBStringField
      FieldName = 'CTPS_ADV'
      Origin = 'ADVOGADO.CTPS_ADV'
      Size = 10
    end
    object DSetAdvProcessoSERIE_ADV: TIBStringField
      FieldName = 'SERIE_ADV'
      Origin = 'ADVOGADO.SERIE_ADV'
      Size = 10
    end
    object DSetAdvProcessoOBS_ADV: TMemoField
      FieldName = 'OBS_ADV'
      Origin = 'ADVOGADO.OBS_ADV'
      BlobType = ftMemo
      Size = 8
    end
  end
  object DSetAdvContrat: TIBDataSet
    Database = DM1.Base
    Transaction = DM1.Transaction
    BufferChunks = 1000
    CachedUpdates = False
    SelectSQL.Strings = (
      'select * from ADVOGADOCONTRAT')
    Left = 170
    Top = 307
    object DSetAdvContratCODADVCONT: TIntegerField
      FieldName = 'CODADVCONT'
      Origin = 'ADVOGADOCONTRAT.CODADVCONT'
      Required = True
    end
    object DSetAdvContratNOMEADVCONT: TIBStringField
      FieldName = 'NOMEADVCONT'
      Origin = 'ADVOGADOCONTRAT.NOMEADVCONT'
      Size = 40
    end
    object DSetAdvContratEMAIADVCONT: TIBStringField
      FieldName = 'EMAIADVCONT'
      Origin = 'ADVOGADOCONTRAT.EMAIADVCONT'
      Size = 30
    end
    object DSetAdvContratDATANASCADVCONT: TDateField
      FieldName = 'DATANASCADVCONT'
      Origin = 'ADVOGADOCONTRAT.DATANASCADVCONT'
    end
    object DSetAdvContratENDADVCONT: TIBStringField
      FieldName = 'ENDADVCONT'
      Origin = 'ADVOGADOCONTRAT.ENDADVCONT'
      Size = 40
    end
    object DSetAdvContratNUMEROADVCONT: TIBStringField
      FieldName = 'NUMEROADVCONT'
      Origin = 'ADVOGADOCONTRAT.NUMEROADVCONT'
      Size = 5
    end
    object DSetAdvContratCOMPLEADVCONT: TIBStringField
      FieldName = 'COMPLEADVCONT'
      Origin = 'ADVOGADOCONTRAT.COMPLEADVCONT'
      Size = 30
    end
    object DSetAdvContratBAIRROADVCONT: TIBStringField
      FieldName = 'BAIRROADVCONT'
      Origin = 'ADVOGADOCONTRAT.BAIRROADVCONT'
      Size = 30
    end
    object DSetAdvContratCIDADEADVCONT: TIBStringField
      FieldName = 'CIDADEADVCONT'
      Origin = 'ADVOGADOCONTRAT.CIDADEADVCONT'
      Size = 30
    end
    object DSetAdvContratUFADVCONT: TIBStringField
      FieldName = 'UFADVCONT'
      Origin = 'ADVOGADOCONTRAT.UFADVCONT'
      Size = 2
    end
    object DSetAdvContratCEPADVCONT: TIBStringField
      FieldName = 'CEPADVCONT'
      Origin = 'ADVOGADOCONTRAT.CEPADVCONT'
      Size = 9
    end
    object DSetAdvContratTELADVCONT: TIBStringField
      FieldName = 'TELADVCONT'
      Origin = 'ADVOGADOCONTRAT.TELADVCONT'
      Size = 13
    end
    object DSetAdvContratTELCELUADVCONT: TIBStringField
      FieldName = 'TELCELUADVCONT'
      Origin = 'ADVOGADOCONTRAT.TELCELUADVCONT'
      Size = 13
    end
    object DSetAdvContratHOMEPAGEADVCONT: TIBStringField
      FieldName = 'HOMEPAGEADVCONT'
      Origin = 'ADVOGADOCONTRAT.HOMEPAGEADVCONT'
      Size = 40
    end
    object DSetAdvContratOABADVCONT: TIBStringField
      FieldName = 'OABADVCONT'
      Origin = 'ADVOGADOCONTRAT.OABADVCONT'
      Size = 10
    end
    object DSetAdvContratVLRHONORAADVCONT: TFloatField
      FieldName = 'VLRHONORAADVCONT'
      Origin = 'ADVOGADOCONTRAT.VLRHONORAADVCONT'
    end
    object DSetAdvContratSALARIOADVCONT: TFloatField
      FieldName = 'SALARIOADVCONT'
      Origin = 'ADVOGADOCONTRAT.SALARIOADVCONT'
    end
    object DSetAdvContratDATADMIADVCONT: TDateField
      FieldName = 'DATADMIADVCONT'
      Origin = 'ADVOGADOCONTRAT.DATADMIADVCONT'
    end
    object DSetAdvContratDATDEMIADVCONT: TDateField
      FieldName = 'DATDEMIADVCONT'
      Origin = 'ADVOGADOCONTRAT.DATDEMIADVCONT'
    end
    object DSetAdvContratESPECIAADVCONT: TIBStringField
      FieldName = 'ESPECIAADVCONT'
      Origin = 'ADVOGADOCONTRAT.ESPECIAADVCONT'
      Size = 30
    end
    object DSetAdvContratRGADVCONT: TIBStringField
      FieldName = 'RGADVCONT'
      Origin = 'ADVOGADOCONTRAT.RGADVCONT'
      Size = 10
    end
    object DSetAdvContratCPFADVCONT: TIBStringField
      FieldName = 'CPFADVCONT'
      Origin = 'ADVOGADOCONTRAT.CPFADVCONT'
      Size = 14
    end
    object DSetAdvContratCTPSADVCONT: TIBStringField
      FieldName = 'CTPSADVCONT'
      Origin = 'ADVOGADOCONTRAT.CTPSADVCONT'
      Size = 10
    end
    object DSetAdvContratSERIEADVCONT: TIBStringField
      FieldName = 'SERIEADVCONT'
      Origin = 'ADVOGADOCONTRAT.SERIEADVCONT'
      Size = 10
    end
    object DSetAdvContratOBSADVCONT: TMemoField
      FieldName = 'OBSADVCONT'
      Origin = 'ADVOGADOCONTRAT.OBSADVCONT'
      BlobType = ftMemo
      Size = 8
    end
  end
  object DSourceAdvcontrat: TDataSource
    DataSet = DSetAdvContrat
    Left = 202
    Top = 307
  end
  object DSetJuizo: TIBDataSet
    Database = DM1.Base
    Transaction = DM1.Transaction
    BufferChunks = 1000
    CachedUpdates = False
    SelectSQL.Strings = (
      'select * from JUIZO')
    Left = 235
    Top = 307
    object DSetJuizoCOD_JUIZO: TIntegerField
      FieldName = 'COD_JUIZO'
      Origin = 'JUIZO.COD_JUIZO'
      Required = True
    end
    object DSetJuizoDESC_JUIZO: TIBStringField
      FieldName = 'DESC_JUIZO'
      Origin = 'JUIZO.DESC_JUIZO'
      Size = 40
    end
    object DSetJuizoEND_JUIZO: TIBStringField
      FieldName = 'END_JUIZO'
      Origin = 'JUIZO.END_JUIZO'
      Size = 40
    end
    object DSetJuizoFONE_JUIZO: TIBStringField
      FieldName = 'FONE_JUIZO'
      Origin = 'JUIZO.FONE_JUIZO'
      Size = 13
    end
    object DSetJuizoCONTAT_JUIZO: TIBStringField
      FieldName = 'CONTAT_JUIZO'
      Origin = 'JUIZO.CONTAT_JUIZO'
      Size = 30
    end
  end
  object DSourceJuizo: TDataSource
    DataSet = DSetJuizo
    Left = 267
    Top = 307
  end
  object DSetCartorio: TIBDataSet
    Database = DM1.Base
    Transaction = DM1.Transaction
    BufferChunks = 1000
    CachedUpdates = False
    SelectSQL.Strings = (
      'select * from CARTORIO')
    Left = 305
    Top = 307
    object DSetCartorioCOD_CART: TIntegerField
      FieldName = 'COD_CART'
      Origin = 'CARTORIO.COD_CART'
      Required = True
    end
    object DSetCartorioDESCRI_CART: TIBStringField
      FieldName = 'DESCRI_CART'
      Origin = 'CARTORIO.DESCRI_CART'
      Size = 40
    end
    object DSetCartorioEND_CART: TIBStringField
      FieldName = 'END_CART'
      Origin = 'CARTORIO.END_CART'
      Size = 40
    end
    object DSetCartorioFONE_CART: TIBStringField
      FieldName = 'FONE_CART'
      Origin = 'CARTORIO.FONE_CART'
      Size = 13
    end
    object DSetCartorioCONTAT_CART: TIBStringField
      FieldName = 'CONTAT_CART'
      Origin = 'CARTORIO.CONTAT_CART'
      Size = 30
    end
  end
  object DSourceCartorio: TDataSource
    DataSet = DSetCartorio
    Left = 337
    Top = 307
  end
  object DSetCliente: TIBDataSet
    Database = DM1.Base
    Transaction = DM1.Transaction
    BufferChunks = 1000
    CachedUpdates = False
    SelectSQL.Strings = (
      'select * from CLIENTE')
    Left = 375
    Top = 307
    object DSetClienteCOD_CLI: TIntegerField
      FieldName = 'COD_CLI'
      Origin = 'CLIENTE.COD_CLI'
      Required = True
    end
    object DSetClienteNOME_CLI: TIBStringField
      FieldName = 'NOME_CLI'
      Origin = 'CLIENTE.NOME_CLI'
      Size = 40
    end
    object DSetClienteDATACAD_CLI: TDateField
      FieldName = 'DATACAD_CLI'
      Origin = 'CLIENTE.DATACAD_CLI'
    end
    object DSetClienteCONHEPOR_CLI: TIBStringField
      FieldName = 'CONHEPOR_CLI'
      Origin = 'CLIENTE.CONHEPOR_CLI'
      Size = 30
    end
    object DSetClienteEMAIL_CLI: TIBStringField
      FieldName = 'EMAIL_CLI'
      Origin = 'CLIENTE.EMAIL_CLI'
      Size = 40
    end
    object DSetClienteNASCIONAL_CLI: TIBStringField
      FieldName = 'NASCIONAL_CLI'
      Origin = 'CLIENTE.NASCIONAL_CLI'
    end
    object DSetClienteSEXO_CLI: TIBStringField
      FieldName = 'SEXO_CLI'
      Origin = 'CLIENTE.SEXO_CLI'
    end
    object DSetClienteESTCIVIL_CLI: TIBStringField
      FieldName = 'ESTCIVIL_CLI'
      Origin = 'CLIENTE.ESTCIVIL_CLI'
    end
    object DSetClientePROF_CLI: TIBStringField
      FieldName = 'PROF_CLI'
      Origin = 'CLIENTE.PROF_CLI'
      Size = 30
    end
    object DSetClienteDATNASC_CLI: TDateField
      FieldName = 'DATNASC_CLI'
      Origin = 'CLIENTE.DATNASC_CLI'
    end
    object DSetClienteTELEFCOMERC_CLI: TIBStringField
      FieldName = 'TELEFCOMERC_CLI'
      Origin = 'CLIENTE.TELEFCOMERC_CLI'
      Size = 13
    end
    object DSetClienteRAMALCOMERC_CLI: TIBStringField
      FieldName = 'RAMALCOMERC_CLI'
      Origin = 'CLIENTE.RAMALCOMERC_CLI'
      Size = 5
    end
    object DSetClienteFAXCOMERC_CLI: TIBStringField
      FieldName = 'FAXCOMERC_CLI'
      Origin = 'CLIENTE.FAXCOMERC_CLI'
      Size = 13
    end
    object DSetClienteTELEF_CLI: TIBStringField
      FieldName = 'TELEF_CLI'
      Origin = 'CLIENTE.TELEF_CLI'
      Size = 13
    end
    object DSetClienteCELU_CLI: TIBStringField
      FieldName = 'CELU_CLI'
      Origin = 'CLIENTE.CELU_CLI'
      Size = 13
    end
    object DSetClienteRG_CLI: TIBStringField
      FieldName = 'RG_CLI'
      Origin = 'CLIENTE.RG_CLI'
      Size = 10
    end
    object DSetClienteCPF_CLI: TIBStringField
      FieldName = 'CPF_CLI'
      Origin = 'CLIENTE.CPF_CLI'
      Size = 14
    end
    object DSetClienteCTPS_CLI: TIBStringField
      FieldName = 'CTPS_CLI'
      Origin = 'CLIENTE.CTPS_CLI'
      Size = 15
    end
    object DSetClienteSERIE_CLI: TIBStringField
      FieldName = 'SERIE_CLI'
      Origin = 'CLIENTE.SERIE_CLI'
      Size = 15
    end
    object DSetClientePIS_CLI: TIBStringField
      FieldName = 'PIS_CLI'
      Origin = 'CLIENTE.PIS_CLI'
      Size = 18
    end
    object DSetClienteEND_CLI: TIBStringField
      FieldName = 'END_CLI'
      Origin = 'CLIENTE.END_CLI'
      Size = 40
    end
    object DSetClienteNUMERO_CLI: TIBStringField
      FieldName = 'NUMERO_CLI'
      Origin = 'CLIENTE.NUMERO_CLI'
      Size = 5
    end
    object DSetClienteCIDADE_CLI: TIBStringField
      FieldName = 'CIDADE_CLI'
      Origin = 'CLIENTE.CIDADE_CLI'
      Size = 30
    end
    object DSetClienteUF_CLI: TIBStringField
      FieldName = 'UF_CLI'
      Origin = 'CLIENTE.UF_CLI'
      Size = 2
    end
    object DSetClienteCEP_CLI: TIBStringField
      FieldName = 'CEP_CLI'
      Origin = 'CLIENTE.CEP_CLI'
      Size = 10
    end
    object DSetClienteBAIRRO_CLI: TIBStringField
      FieldName = 'BAIRRO_CLI'
      Origin = 'CLIENTE.BAIRRO_CLI'
      Size = 30
    end
    object DSetClienteCOMPLE_CLI: TIBStringField
      FieldName = 'COMPLE_CLI'
      Origin = 'CLIENTE.COMPLE_CLI'
      Size = 30
    end
    object DSetClienteRAZSOC_CLI: TIBStringField
      FieldName = 'RAZSOC_CLI'
      Origin = 'CLIENTE.RAZSOC_CLI'
      Size = 40
    end
    object DSetClienteNOMEFANT_CLI: TIBStringField
      FieldName = 'NOMEFANT_CLI'
      Origin = 'CLIENTE.NOMEFANT_CLI'
      Size = 40
    end
    object DSetClienteCNPJ_CLI: TIBStringField
      FieldName = 'CNPJ_CLI'
      Origin = 'CLIENTE.CNPJ_CLI'
      Size = 17
    end
    object DSetClienteINSCEST_CLI: TIBStringField
      FieldName = 'INSCEST_CLI'
      Origin = 'CLIENTE.INSCEST_CLI'
      Size = 15
    end
    object DSetClienteOBS_CLI: TMemoField
      FieldName = 'OBS_CLI'
      Origin = 'CLIENTE.OBS_CLI'
      BlobType = ftMemo
      Size = 8
    end
  end
  object DSourceCliente: TDataSource
    DataSet = DSetCliente
    Left = 408
    Top = 307
  end
  object DSetPContrat: TIBDataSet
    Database = DM1.Base
    Transaction = DM1.Transaction
    BufferChunks = 1000
    CachedUpdates = False
    SelectSQL.Strings = (
      'select * from CONTRATARIA')
    Left = 448
    Top = 307
    object DSetPContratCOD_CONTRA: TIntegerField
      FieldName = 'COD_CONTRA'
      Origin = 'CONTRATARIA.COD_CONTRA'
      Required = True
    end
    object DSetPContratPESSOA_CONTRA: TIBStringField
      FieldName = 'PESSOA_CONTRA'
      Origin = 'CONTRATARIA.PESSOA_CONTRA'
      Size = 15
    end
    object DSetPContratINSCEST_CONTRA: TIBStringField
      FieldName = 'INSCEST_CONTRA'
      Origin = 'CONTRATARIA.INSCEST_CONTRA'
      Size = 15
    end
    object DSetPContratNOME_CONTRA: TIBStringField
      FieldName = 'NOME_CONTRA'
      Origin = 'CONTRATARIA.NOME_CONTRA'
      Size = 40
    end
    object DSetPContratEND_CONTRA: TIBStringField
      FieldName = 'END_CONTRA'
      Origin = 'CONTRATARIA.END_CONTRA'
      Size = 40
    end
    object DSetPContratBAIRRO_CONTRA: TIBStringField
      FieldName = 'BAIRRO_CONTRA'
      Origin = 'CONTRATARIA.BAIRRO_CONTRA'
      Size = 30
    end
    object DSetPContratCEP_CONTRA: TIBStringField
      FieldName = 'CEP_CONTRA'
      Origin = 'CONTRATARIA.CEP_CONTRA'
      Size = 10
    end
    object DSetPContratRG_CONTRA: TIBStringField
      FieldName = 'RG_CONTRA'
      Origin = 'CONTRATARIA.RG_CONTRA'
      Size = 10
    end
    object DSetPContratCPF_CONTRA: TIBStringField
      FieldName = 'CPF_CONTRA'
      Origin = 'CONTRATARIA.CPF_CONTRA'
      Size = 14
    end
    object DSetPContratFAX_CONTRA: TIBStringField
      FieldName = 'FAX_CONTRA'
      Origin = 'CONTRATARIA.FAX_CONTRA'
      Size = 13
    end
    object DSetPContratFONE_CONTRA: TIBStringField
      FieldName = 'FONE_CONTRA'
      Origin = 'CONTRATARIA.FONE_CONTRA'
      Size = 13
    end
    object DSetPContratDATANASC_CONTRA: TDateField
      FieldName = 'DATANASC_CONTRA'
      Origin = 'CONTRATARIA.DATANASC_CONTRA'
    end
    object DSetPContratCIDADE_CONTRA: TIBStringField
      FieldName = 'CIDADE_CONTRA'
      Origin = 'CONTRATARIA.CIDADE_CONTRA'
      Size = 30
    end
    object DSetPContratUF_CONTRA: TIBStringField
      FieldName = 'UF_CONTRA'
      Origin = 'CONTRATARIA.UF_CONTRA'
      Size = 2
    end
    object DSetPContratOBS_CONTRA: TMemoField
      FieldName = 'OBS_CONTRA'
      Origin = 'CONTRATARIA.OBS_CONTRA'
      BlobType = ftMemo
      Size = 8
    end
    object DSetPContratCNPJ_CONTRA: TIBStringField
      FieldName = 'CNPJ_CONTRA'
      Origin = 'CONTRATARIA.CNPJ_CONTRA'
      Size = 18
    end
  end
  object DSourcePContrat: TDataSource
    DataSet = DSetPContrat
    Left = 480
    Top = 307
  end
end
