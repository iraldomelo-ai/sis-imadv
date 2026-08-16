object DM1: TDM1
  OldCreateOrder = False
  Left = 417
  Top = 98
  Height = 449
  Width = 208
  object Transaction: TIBTransaction
    Active = False
    DefaultDatabase = Base
    Params.Strings = (
      'read_committed'
      'rec_version'
      'nowait')
    AutoStopAction = saNone
    Left = 118
    Top = 7
  end
  object Base: TIBDatabase
    Connected = True
    DatabaseName = 'Servidor:C:\Advogar\BD\ADV.GDB'
    Params.Strings = (
      'user_name=SYSDBA'
      'password=masterkey')
    LoginPrompt = False
    DefaultTransaction = Transaction
    IdleTimer = 0
    SQLDialect = 3
    TraceFlags = []
    Left = 24
    Top = 8
  end
  object DSetClassCli: TIBDataSet
    Database = Base
    Transaction = Transaction
    BufferChunks = 1000
    CachedUpdates = False
    DeleteSQL.Strings = (
      'delete from CLASSICLI'
      'where'
      '  COD_CLASSICLI = :OLD_COD_CLASSICLI')
    InsertSQL.Strings = (
      'insert into CLASSICLI'
      '  (COD_CLASSICLI, DESCRICAO_CLASSICLI)'
      'values'
      '  (:COD_CLASSICLI, :DESCRICAO_CLASSICLI)')
    RefreshSQL.Strings = (
      'Select '
      '  COD_CLASSICLI,'
      '  DESCRICAO_CLASSICLI'
      'from CLASSICLI '
      'where'
      '  COD_CLASSICLI = :COD_CLASSICLI')
    SelectSQL.Strings = (
      'select * from CLASSICLI')
    ModifySQL.Strings = (
      'update CLASSICLI'
      'set'
      '  COD_CLASSICLI = :COD_CLASSICLI,'
      '  DESCRICAO_CLASSICLI = :DESCRICAO_CLASSICLI'
      'where'
      '  COD_CLASSICLI = :OLD_COD_CLASSICLI')
    Left = 118
    Top = 58
    object DSetClassCliCOD_CLASSICLI: TIntegerField
      FieldName = 'COD_CLASSICLI'
      Origin = 'CLASSICLI.COD_CLASSICLI'
      Required = True
      DisplayFormat = '00000'
    end
    object DSetClassCliDESCRICAO_CLASSICLI: TIBStringField
      FieldName = 'DESCRICAO_CLASSICLI'
      Origin = 'CLASSICLI.DESCRICAO_CLASSICLI'
      Size = 40
    end
  end
  object DSetEspecAdv: TIBDataSet
    Database = Base
    Transaction = Transaction
    BufferChunks = 1000
    CachedUpdates = False
    DeleteSQL.Strings = (
      'delete from ESPECADVOG'
      'where'
      '  COD_ESPECADVOG = :OLD_COD_ESPECADVOG')
    InsertSQL.Strings = (
      'insert into ESPECADVOG'
      '  (COD_ESPECADVOG, DESCRI_ESPECADVOG)'
      'values'
      '  (:COD_ESPECADVOG, :DESCRI_ESPECADVOG)')
    RefreshSQL.Strings = (
      'Select '
      '  COD_ESPECADVOG,'
      '  DESCRI_ESPECADVOG'
      'from ESPECADVOG '
      'where'
      '  COD_ESPECADVOG = :COD_ESPECADVOG')
    SelectSQL.Strings = (
      'select * from ESPECADVOG')
    ModifySQL.Strings = (
      'update ESPECADVOG'
      'set'
      '  COD_ESPECADVOG = :COD_ESPECADVOG,'
      '  DESCRI_ESPECADVOG = :DESCRI_ESPECADVOG'
      'where'
      '  COD_ESPECADVOG = :OLD_COD_ESPECADVOG')
    Left = 24
    Top = 160
    object DSetEspecAdvCOD_ESPECADVOG: TIntegerField
      FieldName = 'COD_ESPECADVOG'
      Origin = 'ESPECADVOG.COD_ESPECADVOG'
      Required = True
      DisplayFormat = '00000'
    end
    object DSetEspecAdvDESCRI_ESPECADVOG: TIBStringField
      FieldName = 'DESCRI_ESPECADVOG'
      Origin = 'ESPECADVOG.DESCRI_ESPECADVOG'
      Size = 40
    end
  end
  object DSetCartorio: TIBDataSet
    Database = Base
    Transaction = Transaction
    BufferChunks = 1000
    CachedUpdates = False
    DeleteSQL.Strings = (
      'delete from CARTORIO'
      'where'
      '  COD_CART = :OLD_COD_CART')
    InsertSQL.Strings = (
      'insert into CARTORIO'
      '  (COD_CART, DESCRI_CART, END_CART, FONE_CART, CONTAT_CART)'
      'values'
      '  (:COD_CART, :DESCRI_CART, :END_CART, :FONE_CART, :CONTAT_CART)')
    RefreshSQL.Strings = (
      'Select '
      '  COD_CART,'
      '  DESCRI_CART,'
      '  END_CART,'
      '  FONE_CART,'
      '  CONTAT_CART'
      'from CARTORIO '
      'where'
      '  COD_CART = :COD_CART')
    SelectSQL.Strings = (
      'select * from CARTORIO')
    ModifySQL.Strings = (
      'update CARTORIO'
      'set'
      '  COD_CART = :COD_CART,'
      '  DESCRI_CART = :DESCRI_CART,'
      '  END_CART = :END_CART,'
      '  FONE_CART = :FONE_CART,'
      '  CONTAT_CART = :CONTAT_CART'
      'where'
      '  COD_CART = :OLD_COD_CART')
    Left = 120
    Top = 160
    object DSetCartorioCOD_CART: TIntegerField
      FieldName = 'COD_CART'
      Origin = 'CARTORIO.COD_CART'
      Required = True
      DisplayFormat = '00000'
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
      EditMask = '!\(99\)0000-0000;1;_'
      Size = 13
    end
    object DSetCartorioCONTAT_CART: TIBStringField
      FieldName = 'CONTAT_CART'
      Origin = 'CARTORIO.CONTAT_CART'
      Size = 30
    end
  end
  object DSetJuizo: TIBDataSet
    Database = Base
    Transaction = Transaction
    BufferChunks = 1000
    CachedUpdates = False
    DeleteSQL.Strings = (
      'delete from JUIZO'
      'where'
      '  COD_JUIZO = :OLD_COD_JUIZO')
    InsertSQL.Strings = (
      'insert into JUIZO'
      '  (COD_JUIZO, DESC_JUIZO, END_JUIZO, FONE_JUIZO, CONTAT_JUIZO)'
      'values'
      
        '  (:COD_JUIZO, :DESC_JUIZO, :END_JUIZO, :FONE_JUIZO, :CONTAT_JUI' +
        'ZO)')
    RefreshSQL.Strings = (
      'Select '
      '  COD_JUIZO,'
      '  DESC_JUIZO,'
      '  END_JUIZO,'
      '  FONE_JUIZO,'
      '  CONTAT_JUIZO'
      'from JUIZO '
      'where'
      '  COD_JUIZO = :COD_JUIZO')
    SelectSQL.Strings = (
      'select * from JUIZO')
    ModifySQL.Strings = (
      'update JUIZO'
      'set'
      '  COD_JUIZO = :COD_JUIZO,'
      '  DESC_JUIZO = :DESC_JUIZO,'
      '  END_JUIZO = :END_JUIZO,'
      '  FONE_JUIZO = :FONE_JUIZO,'
      '  CONTAT_JUIZO = :CONTAT_JUIZO'
      'where'
      '  COD_JUIZO = :OLD_COD_JUIZO')
    Left = 24
    Top = 208
    object DSetJuizoCOD_JUIZO: TIntegerField
      FieldName = 'COD_JUIZO'
      Origin = 'JUIZO.COD_JUIZO'
      Required = True
      DisplayFormat = '00000'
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
      EditMask = '!\(99\)0000-0000;1;_'
      Size = 13
    end
    object DSetJuizoCONTAT_JUIZO: TIBStringField
      FieldName = 'CONTAT_JUIZO'
      Origin = 'JUIZO.CONTAT_JUIZO'
      Size = 30
    end
  end
  object DSetAcoes: TIBDataSet
    Database = Base
    Transaction = Transaction
    BufferChunks = 1000
    CachedUpdates = False
    DeleteSQL.Strings = (
      'delete from ACAO'
      'where'
      '  COD_ACAO = :OLD_COD_ACAO')
    InsertSQL.Strings = (
      'insert into ACAO'
      '  (COD_ACAO, DESC_ACAO)'
      'values'
      '  (:COD_ACAO, :DESC_ACAO)')
    RefreshSQL.Strings = (
      'Select '
      '  COD_ACAO,'
      '  DESC_ACAO'
      'from ACAO '
      'where'
      '  COD_ACAO = :COD_ACAO')
    SelectSQL.Strings = (
      'select * from ACAO')
    ModifySQL.Strings = (
      'update ACAO'
      'set'
      '  COD_ACAO = :COD_ACAO,'
      '  DESC_ACAO = :DESC_ACAO'
      'where'
      '  COD_ACAO = :OLD_COD_ACAO')
    Left = 119
    Top = 209
    object DSetAcoesCOD_ACAO: TIntegerField
      FieldName = 'COD_ACAO'
      Origin = 'ACAO.COD_ACAO'
      Required = True
      DisplayFormat = '00000'
    end
    object DSetAcoesDESC_ACAO: TIBStringField
      FieldName = 'DESC_ACAO'
      Origin = 'ACAO.DESC_ACAO'
      Size = 40
    end
  end
  object DSetPContrat: TIBDataSet
    Database = Base
    Transaction = Transaction
    BufferChunks = 1000
    CachedUpdates = False
    DeleteSQL.Strings = (
      'delete from CONTRATARIA'
      'where'
      '  COD_CONTRA = :OLD_COD_CONTRA')
    InsertSQL.Strings = (
      'insert into CONTRATARIA'
      
        '  (COD_CONTRA, PESSOA_CONTRA, INSCEST_CONTRA, NOME_CONTRA, END_C' +
        'ONTRA, '
      
        '   BAIRRO_CONTRA, CEP_CONTRA, RG_CONTRA, CPF_CONTRA, FAX_CONTRA,' +
        ' FONE_CONTRA, '
      
        '   DATANASC_CONTRA, CIDADE_CONTRA, UF_CONTRA, OBS_CONTRA, CNPJ_C' +
        'ONTRA)'
      'values'
      
        '  (:COD_CONTRA, :PESSOA_CONTRA, :INSCEST_CONTRA, :NOME_CONTRA, :' +
        'END_CONTRA, '
      
        '   :BAIRRO_CONTRA, :CEP_CONTRA, :RG_CONTRA, :CPF_CONTRA, :FAX_CO' +
        'NTRA, :FONE_CONTRA, '
      
        '   :DATANASC_CONTRA, :CIDADE_CONTRA, :UF_CONTRA, :OBS_CONTRA, :C' +
        'NPJ_CONTRA)')
    RefreshSQL.Strings = (
      'Select '
      '  COD_CONTRA,'
      '  PESSOA_CONTRA,'
      '  INSCEST_CONTRA,'
      '  NOME_CONTRA,'
      '  END_CONTRA,'
      '  BAIRRO_CONTRA,'
      '  CEP_CONTRA,'
      '  RG_CONTRA,'
      '  CPF_CONTRA,'
      '  FAX_CONTRA,'
      '  FONE_CONTRA,'
      '  DATANASC_CONTRA,'
      '  CIDADE_CONTRA,'
      '  UF_CONTRA,'
      '  OBS_CONTRA,'
      '  CNPJ_CONTRA'
      'from CONTRATARIA '
      'where'
      '  COD_CONTRA = :COD_CONTRA')
    SelectSQL.Strings = (
      'select * from CONTRATARIA')
    ModifySQL.Strings = (
      'update CONTRATARIA'
      'set'
      '  COD_CONTRA = :COD_CONTRA,'
      '  PESSOA_CONTRA = :PESSOA_CONTRA,'
      '  INSCEST_CONTRA = :INSCEST_CONTRA,'
      '  NOME_CONTRA = :NOME_CONTRA,'
      '  END_CONTRA = :END_CONTRA,'
      '  BAIRRO_CONTRA = :BAIRRO_CONTRA,'
      '  CEP_CONTRA = :CEP_CONTRA,'
      '  RG_CONTRA = :RG_CONTRA,'
      '  CPF_CONTRA = :CPF_CONTRA,'
      '  FAX_CONTRA = :FAX_CONTRA,'
      '  FONE_CONTRA = :FONE_CONTRA,'
      '  DATANASC_CONTRA = :DATANASC_CONTRA,'
      '  CIDADE_CONTRA = :CIDADE_CONTRA,'
      '  UF_CONTRA = :UF_CONTRA,'
      '  OBS_CONTRA = :OBS_CONTRA,'
      '  CNPJ_CONTRA = :CNPJ_CONTRA'
      'where'
      '  COD_CONTRA = :OLD_COD_CONTRA')
    Left = 24
    Top = 257
    object DSetPContratCOD_CONTRA: TIntegerField
      FieldName = 'COD_CONTRA'
      Origin = 'CONTRATARIA.COD_CONTRA'
      Required = True
      DisplayFormat = '00000'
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
      EditMask = '00.000\-999;1;_'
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
      EditMask = '000\.000\.000-00;1;_'
      Size = 14
    end
    object DSetPContratFAX_CONTRA: TIBStringField
      FieldName = 'FAX_CONTRA'
      Origin = 'CONTRATARIA.FAX_CONTRA'
      EditMask = '!\(99\)0000-0000;1;_'
      Size = 13
    end
    object DSetPContratFONE_CONTRA: TIBStringField
      FieldName = 'FONE_CONTRA'
      Origin = 'CONTRATARIA.FONE_CONTRA'
      EditMask = '!\(99\)0000-0000;1;_'
      Size = 13
    end
    object DSetPContratDATANASC_CONTRA: TDateField
      FieldName = 'DATANASC_CONTRA'
      Origin = 'CONTRATARIA.DATANASC_CONTRA'
      EditMask = '!99/99/0000;1;_'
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
      EditMask = '00.000\.000\/0000-00;1;_'
      Size = 18
    end
  end
  object DSetAcomp: TIBDataSet
    Database = Base
    Transaction = Transaction
    BufferChunks = 1000
    CachedUpdates = False
    DeleteSQL.Strings = (
      'delete from ACOMPANHAMENTO'
      'where'
      '  CODAC = :OLD_CODAC')
    InsertSQL.Strings = (
      'insert into ACOMPANHAMENTO'
      
        '  (CODAC, CODACPROC, LOCALTRAN, PASTAPROC, DATAPROC, CLIENTEPROC' +
        ', ADVOGADO, '
      '   DATAAC, HORARIOAC, DESCRICAOAC)'
      'values'
      
        '  (:CODAC, :CODACPROC, :LOCALTRAN, :PASTAPROC, :DATAPROC, :CLIEN' +
        'TEPROC, '
      '   :ADVOGADO, :DATAAC, :HORARIOAC, :DESCRICAOAC)')
    RefreshSQL.Strings = (
      'Select '
      '  CODAC,'
      '  CODACPROC,'
      '  LOCALTRAN,'
      '  PASTAPROC,'
      '  DATAPROC,'
      '  CLIENTEPROC,'
      '  ADVOGADO,'
      '  DATAAC,'
      '  HORARIOAC,'
      '  DESCRICAOAC'
      'from ACOMPANHAMENTO '
      'where'
      '  CODAC = :CODAC')
    SelectSQL.Strings = (
      'select * from ACOMPANHAMENTO')
    ModifySQL.Strings = (
      'update ACOMPANHAMENTO'
      'set'
      '  CODAC = :CODAC,'
      '  CODACPROC = :CODACPROC,'
      '  LOCALTRAN = :LOCALTRAN,'
      '  PASTAPROC = :PASTAPROC,'
      '  DATAPROC = :DATAPROC,'
      '  CLIENTEPROC = :CLIENTEPROC,'
      '  ADVOGADO = :ADVOGADO,'
      '  DATAAC = :DATAAC,'
      '  HORARIOAC = :HORARIOAC,'
      '  DESCRICAOAC = :DESCRICAOAC'
      'where'
      '  CODAC = :OLD_CODAC')
    Left = 24
    Top = 304
    object DSetAcompCODAC: TIntegerField
      FieldName = 'CODAC'
      Origin = 'ACOMPANHAMENTO.CODAC'
      Required = True
      DisplayFormat = '00000'
    end
    object DSetAcompCODACPROC: TIntegerField
      FieldName = 'CODACPROC'
      Origin = 'ACOMPANHAMENTO.CODACPROC'
      Required = True
    end
    object DSetAcompLOCALTRAN: TIBStringField
      FieldName = 'LOCALTRAN'
      Origin = 'ACOMPANHAMENTO.LOCALTRAN'
      Size = 30
    end
    object DSetAcompPASTAPROC: TIntegerField
      FieldName = 'PASTAPROC'
      Origin = 'ACOMPANHAMENTO.PASTAPROC'
      Required = True
    end
    object DSetAcompDATAPROC: TDateField
      FieldName = 'DATAPROC'
      Origin = 'ACOMPANHAMENTO.DATAPROC'
      EditMask = '!99/99/0000;1;_'
    end
    object DSetAcompCLIENTEPROC: TIBStringField
      FieldName = 'CLIENTEPROC'
      Origin = 'ACOMPANHAMENTO.CLIENTEPROC'
      Size = 40
    end
    object DSetAcompADVOGADO: TIBStringField
      FieldName = 'ADVOGADO'
      Origin = 'ACOMPANHAMENTO.ADVOGADO'
      Size = 40
    end
    object DSetAcompDATAAC: TDateField
      FieldName = 'DATAAC'
      Origin = 'ACOMPANHAMENTO.DATAAC'
      EditMask = '!99/99/0000;1;_'
    end
    object DSetAcompHORARIOAC: TIBStringField
      FieldName = 'HORARIOAC'
      Origin = 'ACOMPANHAMENTO.HORARIOAC'
      EditMask = '!90:00;1;_'
      Size = 5
    end
    object DSetAcompDESCRICAOAC: TIBStringField
      FieldName = 'DESCRICAOAC'
      Origin = 'ACOMPANHAMENTO.DESCRICAOAC'
      Size = 80
    end
  end
  object DSetAgenda: TIBDataSet
    Database = Base
    Transaction = Transaction
    BufferChunks = 1000
    CachedUpdates = False
    DeleteSQL.Strings = (
      'delete from AGENDA'
      'where'
      '  CODIGO = :OLD_CODIGO')
    InsertSQL.Strings = (
      'insert into AGENDA'
      '  (CODIGO, NOME, DATA, HORA, FONE, CELULAR, EMAIL, ASSUNTO)'
      'values'
      
        '  (:CODIGO, :NOME, :DATA, :HORA, :FONE, :CELULAR, :EMAIL, :ASSUN' +
        'TO)')
    RefreshSQL.Strings = (
      'Select '
      '  CODIGO,'
      '  NOME,'
      '  DATA,'
      '  HORA,'
      '  FONE,'
      '  CELULAR,'
      '  EMAIL,'
      '  ASSUNTO'
      'from AGENDA '
      'where'
      '  CODIGO = :CODIGO')
    SelectSQL.Strings = (
      'select * from AGENDA')
    ModifySQL.Strings = (
      'update AGENDA'
      'set'
      '  CODIGO = :CODIGO,'
      '  NOME = :NOME,'
      '  DATA = :DATA,'
      '  HORA = :HORA,'
      '  FONE = :FONE,'
      '  CELULAR = :CELULAR,'
      '  EMAIL = :EMAIL,'
      '  ASSUNTO = :ASSUNTO'
      'where'
      '  CODIGO = :OLD_CODIGO')
    Left = 120
    Top = 304
    object DSetAgendaCODIGO: TIntegerField
      FieldName = 'CODIGO'
      Origin = 'AGENDA.CODIGO'
      Required = True
      DisplayFormat = '00000'
    end
    object DSetAgendaNOME: TIBStringField
      FieldName = 'NOME'
      Origin = 'AGENDA.NOME'
      Size = 40
    end
    object DSetAgendaDATA: TDateField
      FieldName = 'DATA'
      Origin = 'AGENDA.DATA'
      EditMask = '!99/99/0000;1;_'
    end
    object DSetAgendaHORA: TIBStringField
      FieldName = 'HORA'
      Origin = 'AGENDA.HORA'
      EditMask = '!90:00;1;_'
      Size = 5
    end
    object DSetAgendaFONE: TIBStringField
      FieldName = 'FONE'
      Origin = 'AGENDA.FONE'
      EditMask = '!\(99\)0000-0000;1;_'
      Size = 13
    end
    object DSetAgendaCELULAR: TIBStringField
      FieldName = 'CELULAR'
      Origin = 'AGENDA.CELULAR'
      EditMask = '!\(99\)0000-0000;1;_'
      Size = 13
    end
    object DSetAgendaEMAIL: TIBStringField
      FieldName = 'EMAIL'
      Origin = 'AGENDA.EMAIL'
      Size = 40
    end
    object DSetAgendaASSUNTO: TIBStringField
      FieldName = 'ASSUNTO'
      Origin = 'AGENDA.ASSUNTO'
      Size = 100
    end
  end
  object DSetContApag: TIBDataSet
    Database = Base
    Transaction = Transaction
    OnNewRecord = DSetContApagNewRecord
    BufferChunks = 1000
    CachedUpdates = False
    DeleteSQL.Strings = (
      'delete from CONTAPAGAR'
      'where'
      '  CODAPAGAR = :OLD_CODAPAGAR')
    InsertSQL.Strings = (
      'insert into CONTAPAGAR'
      
        '  (CODAPAGAR, DATEMISSAO, DATVENC, TIPO, NUMERO, CLIENTE, VALOR,' +
        ' DATALIQUIDA, '
      '   VALORPAGO, PORTADOR, SITUACAO, HISTORICO)'
      'values'
      
        '  (:CODAPAGAR, :DATEMISSAO, :DATVENC, :TIPO, :NUMERO, :CLIENTE, ' +
        ':VALOR, '
      '   :DATALIQUIDA, :VALORPAGO, :PORTADOR, :SITUACAO, :HISTORICO)')
    RefreshSQL.Strings = (
      'Select '
      '  CODAPAGAR,'
      '  DATEMISSAO,'
      '  DATVENC,'
      '  TIPO,'
      '  NUMERO,'
      '  CLIENTE,'
      '  VALOR,'
      '  DATALIQUIDA,'
      '  VALORPAGO,'
      '  PORTADOR,'
      '  SITUACAO,'
      '  HISTORICO'
      'from CONTAPAGAR '
      'where'
      '  CODAPAGAR = :CODAPAGAR')
    SelectSQL.Strings = (
      'select * from CONTAPAGAR')
    ModifySQL.Strings = (
      'update CONTAPAGAR'
      'set'
      '  CODAPAGAR = :CODAPAGAR,'
      '  DATEMISSAO = :DATEMISSAO,'
      '  DATVENC = :DATVENC,'
      '  TIPO = :TIPO,'
      '  NUMERO = :NUMERO,'
      '  CLIENTE = :CLIENTE,'
      '  VALOR = :VALOR,'
      '  DATALIQUIDA = :DATALIQUIDA,'
      '  VALORPAGO = :VALORPAGO,'
      '  PORTADOR = :PORTADOR,'
      '  SITUACAO = :SITUACAO,'
      '  HISTORICO = :HISTORICO'
      'where'
      '  CODAPAGAR = :OLD_CODAPAGAR')
    Left = 24
    Top = 352
    object DSetContApagCODAPAGAR: TIntegerField
      FieldName = 'CODAPAGAR'
      Origin = 'CONTAPAGAR.CODAPAGAR'
      Required = True
      DisplayFormat = '00000'
    end
    object DSetContApagDATEMISSAO: TDateField
      FieldName = 'DATEMISSAO'
      Origin = 'CONTAPAGAR.DATEMISSAO'
      EditMask = '!99/99/0000;1;_'
    end
    object DSetContApagDATVENC: TDateField
      FieldName = 'DATVENC'
      Origin = 'CONTAPAGAR.DATVENC'
      EditMask = '!99/99/0000;1;_'
    end
    object DSetContApagTIPO: TIBStringField
      FieldName = 'TIPO'
      Origin = 'CONTAPAGAR.TIPO'
    end
    object DSetContApagNUMERO: TIBStringField
      FieldName = 'NUMERO'
      Origin = 'CONTAPAGAR.NUMERO'
      Size = 10
    end
    object DSetContApagCLIENTE: TIBStringField
      FieldName = 'CLIENTE'
      Origin = 'CONTAPAGAR.CLIENTE'
      Size = 40
    end
    object DSetContApagVALOR: TFloatField
      FieldName = 'VALOR'
      Origin = 'CONTAPAGAR.VALOR'
      currency = True
    end
    object DSetContApagDATALIQUIDA: TDateField
      FieldName = 'DATALIQUIDA'
      Origin = 'CONTAPAGAR.DATALIQUIDA'
      EditMask = '!99/99/0000;1;_'
    end
    object DSetContApagVALORPAGO: TFloatField
      FieldName = 'VALORPAGO'
      Origin = 'CONTAPAGAR.VALORPAGO'
      currency = True
    end
    object DSetContApagPORTADOR: TIBStringField
      FieldName = 'PORTADOR'
      Origin = 'CONTAPAGAR.PORTADOR'
      Size = 40
    end
    object DSetContApagSITUACAO: TIBStringField
      FieldName = 'SITUACAO'
      Origin = 'CONTAPAGAR.SITUACAO'
    end
    object DSetContApagHISTORICO: TIBStringField
      FieldName = 'HISTORICO'
      Origin = 'CONTAPAGAR.HISTORICO'
      Size = 250
    end
  end
  object DSetContAreceb: TIBDataSet
    Database = Base
    Transaction = Transaction
    OnNewRecord = DSetContArecebNewRecord
    BufferChunks = 1000
    CachedUpdates = False
    DeleteSQL.Strings = (
      'delete from CONTRECEB'
      'where'
      '  CODRECEB = :OLD_CODRECEB')
    InsertSQL.Strings = (
      'insert into CONTRECEB'
      
        '  (CODRECEB, DATEMISSAO, DATVENC, TIPO, NUMERO, CLIENTE, VALOR, ' +
        'DATALIQUIDA, '
      '   VALORPAGO, PORTADOR, SITUACAO, PARCELA, HISTORICO)'
      'values'
      
        '  (:CODRECEB, :DATEMISSAO, :DATVENC, :TIPO, :NUMERO, :CLIENTE, :' +
        'VALOR, '
      
        '   :DATALIQUIDA, :VALORPAGO, :PORTADOR, :SITUACAO, :PARCELA, :HI' +
        'STORICO)')
    RefreshSQL.Strings = (
      'Select '
      '  CODRECEB,'
      '  DATEMISSAO,'
      '  DATVENC,'
      '  TIPO,'
      '  NUMERO,'
      '  CLIENTE,'
      '  VALOR,'
      '  DATALIQUIDA,'
      '  VALORPAGO,'
      '  PORTADOR,'
      '  SITUACAO,'
      '  PARCELA,'
      '  HISTORICO'
      'from CONTRECEB '
      'where'
      '  CODRECEB = :CODRECEB')
    SelectSQL.Strings = (
      'select * from CONTRECEB')
    ModifySQL.Strings = (
      'update CONTRECEB'
      'set'
      '  CODRECEB = :CODRECEB,'
      '  DATEMISSAO = :DATEMISSAO,'
      '  DATVENC = :DATVENC,'
      '  TIPO = :TIPO,'
      '  NUMERO = :NUMERO,'
      '  CLIENTE = :CLIENTE,'
      '  VALOR = :VALOR,'
      '  DATALIQUIDA = :DATALIQUIDA,'
      '  VALORPAGO = :VALORPAGO,'
      '  PORTADOR = :PORTADOR,'
      '  SITUACAO = :SITUACAO,'
      '  PARCELA = :PARCELA,'
      '  HISTORICO = :HISTORICO'
      'where'
      '  CODRECEB = :OLD_CODRECEB')
    Left = 117
    Top = 352
    object DSetContArecebCODRECEB: TIntegerField
      FieldName = 'CODRECEB'
      Origin = 'CONTRECEB.CODRECEB'
      Required = True
      DisplayFormat = '00000'
    end
    object DSetContArecebDATEMISSAO: TDateField
      FieldName = 'DATEMISSAO'
      Origin = 'CONTRECEB.DATEMISSAO'
      EditMask = '!99/99/0000;1;_'
    end
    object DSetContArecebDATVENC: TDateField
      FieldName = 'DATVENC'
      Origin = 'CONTRECEB.DATVENC'
      EditMask = '!99/99/0000;1;_'
    end
    object DSetContArecebTIPO: TIBStringField
      FieldName = 'TIPO'
      Origin = 'CONTRECEB.TIPO'
    end
    object DSetContArecebNUMERO: TIBStringField
      FieldName = 'NUMERO'
      Origin = 'CONTRECEB.NUMERO'
      Size = 10
    end
    object DSetContArecebCLIENTE: TIBStringField
      FieldName = 'CLIENTE'
      Origin = 'CONTRECEB.CLIENTE'
      Size = 40
    end
    object DSetContArecebVALOR: TFloatField
      FieldName = 'VALOR'
      Origin = 'CONTRECEB.VALOR'
      currency = True
    end
    object DSetContArecebDATALIQUIDA: TDateField
      FieldName = 'DATALIQUIDA'
      Origin = 'CONTRECEB.DATALIQUIDA'
      EditMask = '!99/99/0000;1;_'
    end
    object DSetContArecebVALORPAGO: TFloatField
      FieldName = 'VALORPAGO'
      Origin = 'CONTRECEB.VALORPAGO'
      currency = True
    end
    object DSetContArecebPORTADOR: TIBStringField
      FieldName = 'PORTADOR'
      Origin = 'CONTRECEB.PORTADOR'
      Size = 40
    end
    object DSetContArecebSITUACAO: TIBStringField
      FieldName = 'SITUACAO'
      Origin = 'CONTRECEB.SITUACAO'
    end
    object DSetContArecebPARCELA: TIBStringField
      FieldName = 'PARCELA'
      Origin = 'CONTRECEB.PARCELA'
      Size = 5
    end
    object DSetContArecebHISTORICO: TIBStringField
      FieldName = 'HISTORICO'
      Origin = 'CONTRECEB.HISTORICO'
      Size = 250
    end
  end
  object DSetClient: TIBDataSet
    Database = Base
    Transaction = Transaction
    BufferChunks = 1000
    CachedUpdates = False
    DeleteSQL.Strings = (
      'delete from CLIENTE'
      'where'
      '  COD_CLI = :OLD_COD_CLI')
    InsertSQL.Strings = (
      'insert into CLIENTE'
      
        '  (COD_CLI, NOME_CLI, DATACAD_CLI, CONHEPOR_CLI, EMAIL_CLI, NASC' +
        'IONAL_CLI, '
      
        '   SEXO_CLI, ESTCIVIL_CLI, PROF_CLI, DATNASC_CLI, TELEFCOMERC_CL' +
        'I, RAMALCOMERC_CLI, '
      
        '   FAXCOMERC_CLI, TELEF_CLI, CELU_CLI, RG_CLI, CPF_CLI, CTPS_CLI' +
        ', SERIE_CLI, '
      
        '   PIS_CLI, END_CLI, NUMERO_CLI, CIDADE_CLI, UF_CLI, CEP_CLI, BA' +
        'IRRO_CLI, '
      
        '   RAZSOC_CLI, NOMEFANT_CLI, INSCEST_CLI, OBS_CLI, CNPJ_CLI, COM' +
        'PLE_CLI)'
      'values'
      
        '  (:COD_CLI, :NOME_CLI, :DATACAD_CLI, :CONHEPOR_CLI, :EMAIL_CLI,' +
        ' :NASCIONAL_CLI, '
      
        '   :SEXO_CLI, :ESTCIVIL_CLI, :PROF_CLI, :DATNASC_CLI, :TELEFCOME' +
        'RC_CLI, '
      
        '   :RAMALCOMERC_CLI, :FAXCOMERC_CLI, :TELEF_CLI, :CELU_CLI, :RG_' +
        'CLI, :CPF_CLI, '
      
        '   :CTPS_CLI, :SERIE_CLI, :PIS_CLI, :END_CLI, :NUMERO_CLI, :CIDA' +
        'DE_CLI, '
      
        '   :UF_CLI, :CEP_CLI, :BAIRRO_CLI, :RAZSOC_CLI, :NOMEFANT_CLI, :' +
        'INSCEST_CLI, '
      '   :OBS_CLI, :CNPJ_CLI, :COMPLE_CLI)')
    RefreshSQL.Strings = (
      'Select '
      '  COD_CLI,'
      '  NOME_CLI,'
      '  DATACAD_CLI,'
      '  CONHEPOR_CLI,'
      '  EMAIL_CLI,'
      '  NASCIONAL_CLI,'
      '  SEXO_CLI,'
      '  ESTCIVIL_CLI,'
      '  PROF_CLI,'
      '  DATNASC_CLI,'
      '  TELEFCOMERC_CLI,'
      '  RAMALCOMERC_CLI,'
      '  FAXCOMERC_CLI,'
      '  TELEF_CLI,'
      '  CELU_CLI,'
      '  RG_CLI,'
      '  CPF_CLI,'
      '  CTPS_CLI,'
      '  SERIE_CLI,'
      '  PIS_CLI,'
      '  END_CLI,'
      '  NUMERO_CLI,'
      '  CIDADE_CLI,'
      '  UF_CLI,'
      '  CEP_CLI,'
      '  BAIRRO_CLI,'
      '  RAZSOC_CLI,'
      '  NOMEFANT_CLI,'
      '  INSCEST_CLI,'
      '  OBS_CLI,'
      '  CNPJ_CLI,'
      '  COMPLE_CLI'
      'from CLIENTE '
      'where'
      '  COD_CLI = :COD_CLI')
    SelectSQL.Strings = (
      'select * from CLIENTE')
    ModifySQL.Strings = (
      'update CLIENTE'
      'set'
      '  COD_CLI = :COD_CLI,'
      '  NOME_CLI = :NOME_CLI,'
      '  DATACAD_CLI = :DATACAD_CLI,'
      '  CONHEPOR_CLI = :CONHEPOR_CLI,'
      '  EMAIL_CLI = :EMAIL_CLI,'
      '  NASCIONAL_CLI = :NASCIONAL_CLI,'
      '  SEXO_CLI = :SEXO_CLI,'
      '  ESTCIVIL_CLI = :ESTCIVIL_CLI,'
      '  PROF_CLI = :PROF_CLI,'
      '  DATNASC_CLI = :DATNASC_CLI,'
      '  TELEFCOMERC_CLI = :TELEFCOMERC_CLI,'
      '  RAMALCOMERC_CLI = :RAMALCOMERC_CLI,'
      '  FAXCOMERC_CLI = :FAXCOMERC_CLI,'
      '  TELEF_CLI = :TELEF_CLI,'
      '  CELU_CLI = :CELU_CLI,'
      '  RG_CLI = :RG_CLI,'
      '  CPF_CLI = :CPF_CLI,'
      '  CTPS_CLI = :CTPS_CLI,'
      '  SERIE_CLI = :SERIE_CLI,'
      '  PIS_CLI = :PIS_CLI,'
      '  END_CLI = :END_CLI,'
      '  NUMERO_CLI = :NUMERO_CLI,'
      '  CIDADE_CLI = :CIDADE_CLI,'
      '  UF_CLI = :UF_CLI,'
      '  CEP_CLI = :CEP_CLI,'
      '  BAIRRO_CLI = :BAIRRO_CLI,'
      '  RAZSOC_CLI = :RAZSOC_CLI,'
      '  NOMEFANT_CLI = :NOMEFANT_CLI,'
      '  INSCEST_CLI = :INSCEST_CLI,'
      '  OBS_CLI = :OBS_CLI,'
      '  CNPJ_CLI = :CNPJ_CLI,'
      '  COMPLE_CLI = :COMPLE_CLI'
      'where'
      '  COD_CLI = :OLD_COD_CLI')
    Left = 24
    Top = 58
    object DSetClientCOD_CLI: TIntegerField
      FieldName = 'COD_CLI'
      Origin = 'CLIENTE.COD_CLI'
      Required = True
      DisplayFormat = '00000'
    end
    object DSetClientNOME_CLI: TIBStringField
      FieldName = 'NOME_CLI'
      Origin = 'CLIENTE.NOME_CLI'
      Size = 40
    end
    object DSetClientDATACAD_CLI: TDateField
      FieldName = 'DATACAD_CLI'
      Origin = 'CLIENTE.DATACAD_CLI'
      EditMask = '!99/99/0000;1;_'
    end
    object DSetClientCONHEPOR_CLI: TIBStringField
      FieldName = 'CONHEPOR_CLI'
      Origin = 'CLIENTE.CONHEPOR_CLI'
      Size = 30
    end
    object DSetClientEMAIL_CLI: TIBStringField
      FieldName = 'EMAIL_CLI'
      Origin = 'CLIENTE.EMAIL_CLI'
      Size = 40
    end
    object DSetClientNASCIONAL_CLI: TIBStringField
      FieldName = 'NASCIONAL_CLI'
      Origin = 'CLIENTE.NASCIONAL_CLI'
    end
    object DSetClientSEXO_CLI: TIBStringField
      FieldName = 'SEXO_CLI'
      Origin = 'CLIENTE.SEXO_CLI'
    end
    object DSetClientESTCIVIL_CLI: TIBStringField
      FieldName = 'ESTCIVIL_CLI'
      Origin = 'CLIENTE.ESTCIVIL_CLI'
    end
    object DSetClientPROF_CLI: TIBStringField
      FieldName = 'PROF_CLI'
      Origin = 'CLIENTE.PROF_CLI'
      Size = 30
    end
    object DSetClientDATNASC_CLI: TDateField
      FieldName = 'DATNASC_CLI'
      Origin = 'CLIENTE.DATNASC_CLI'
      EditMask = '!99/99/0000;1;_'
    end
    object DSetClientTELEFCOMERC_CLI: TIBStringField
      FieldName = 'TELEFCOMERC_CLI'
      Origin = 'CLIENTE.TELEFCOMERC_CLI'
      EditMask = '!\(99\)0000-0000;1;_'
      Size = 13
    end
    object DSetClientRAMALCOMERC_CLI: TIBStringField
      FieldName = 'RAMALCOMERC_CLI'
      Origin = 'CLIENTE.RAMALCOMERC_CLI'
      Size = 5
    end
    object DSetClientFAXCOMERC_CLI: TIBStringField
      FieldName = 'FAXCOMERC_CLI'
      Origin = 'CLIENTE.FAXCOMERC_CLI'
      EditMask = '!\(99\)0000-0000;1;_'
      Size = 13
    end
    object DSetClientTELEF_CLI: TIBStringField
      FieldName = 'TELEF_CLI'
      Origin = 'CLIENTE.TELEF_CLI'
      EditMask = '!\(99\)0000-0000;1;_'
      Size = 13
    end
    object DSetClientCELU_CLI: TIBStringField
      FieldName = 'CELU_CLI'
      Origin = 'CLIENTE.CELU_CLI'
      EditMask = '!\(99\)0000-0000;1;_'
      Size = 13
    end
    object DSetClientRG_CLI: TIBStringField
      FieldName = 'RG_CLI'
      Origin = 'CLIENTE.RG_CLI'
      Size = 10
    end
    object DSetClientCPF_CLI: TIBStringField
      FieldName = 'CPF_CLI'
      Origin = 'CLIENTE.CPF_CLI'
      EditMask = '000\.000\.000-00;1;_'
      Size = 14
    end
    object DSetClientCTPS_CLI: TIBStringField
      FieldName = 'CTPS_CLI'
      Origin = 'CLIENTE.CTPS_CLI'
      Size = 15
    end
    object DSetClientSERIE_CLI: TIBStringField
      FieldName = 'SERIE_CLI'
      Origin = 'CLIENTE.SERIE_CLI'
      Size = 15
    end
    object DSetClientPIS_CLI: TIBStringField
      FieldName = 'PIS_CLI'
      Origin = 'CLIENTE.PIS_CLI'
      Size = 18
    end
    object DSetClientEND_CLI: TIBStringField
      FieldName = 'END_CLI'
      Origin = 'CLIENTE.END_CLI'
      Size = 40
    end
    object DSetClientNUMERO_CLI: TIBStringField
      FieldName = 'NUMERO_CLI'
      Origin = 'CLIENTE.NUMERO_CLI'
      Size = 5
    end
    object DSetClientCIDADE_CLI: TIBStringField
      FieldName = 'CIDADE_CLI'
      Origin = 'CLIENTE.CIDADE_CLI'
      Size = 30
    end
    object DSetClientUF_CLI: TIBStringField
      FieldName = 'UF_CLI'
      Origin = 'CLIENTE.UF_CLI'
      Size = 2
    end
    object DSetClientCEP_CLI: TIBStringField
      FieldName = 'CEP_CLI'
      Origin = 'CLIENTE.CEP_CLI'
      EditMask = '00.000\-999;1;_'
      Size = 10
    end
    object DSetClientBAIRRO_CLI: TIBStringField
      FieldName = 'BAIRRO_CLI'
      Origin = 'CLIENTE.BAIRRO_CLI'
      Size = 30
    end
    object DSetClientRAZSOC_CLI: TIBStringField
      FieldName = 'RAZSOC_CLI'
      Origin = 'CLIENTE.RAZSOC_CLI'
      Size = 40
    end
    object DSetClientNOMEFANT_CLI: TIBStringField
      FieldName = 'NOMEFANT_CLI'
      Origin = 'CLIENTE.NOMEFANT_CLI'
      Size = 40
    end
    object DSetClientINSCEST_CLI: TIBStringField
      FieldName = 'INSCEST_CLI'
      Origin = 'CLIENTE.INSCEST_CLI'
      Size = 15
    end
    object DSetClientOBS_CLI: TMemoField
      FieldName = 'OBS_CLI'
      Origin = 'CLIENTE.OBS_CLI'
      BlobType = ftMemo
      Size = 8
    end
    object DSetClientCNPJ_CLI: TIBStringField
      FieldName = 'CNPJ_CLI'
      Origin = 'CLIENTE.CNPJ_CLI'
      EditMask = '00.000\.000\/0000-00;1;_'
      Size = 18
    end
    object DSetClientCOMPLE_CLI: TIBStringField
      FieldName = 'COMPLE_CLI'
      Origin = 'CLIENTE.COMPLE_CLI'
      Size = 50
    end
  end
  object DSetCadAdvogCont: TIBDataSet
    Database = Base
    Transaction = Transaction
    BufferChunks = 1000
    CachedUpdates = False
    DeleteSQL.Strings = (
      'delete from ADVOGADOCONTRAT'
      'where'
      '  CODADVCONT = :OLD_CODADVCONT')
    InsertSQL.Strings = (
      'insert into ADVOGADOCONTRAT'
      
        '  (CODADVCONT, NOMEADVCONT, EMAIADVCONT, DATANASCADVCONT, ENDADV' +
        'CONT, NUMEROADVCONT, '
      
        '   BAIRROADVCONT, CIDADEADVCONT, UFADVCONT, TELADVCONT, TELCELUA' +
        'DVCONT, '
      
        '   HOMEPAGEADVCONT, OABADVCONT, VLRHONORAADVCONT, SALARIOADVCONT' +
        ', DATADMIADVCONT, '
      
        '   DATDEMIADVCONT, ESPECIAADVCONT, RGADVCONT, CPFADVCONT, CTPSAD' +
        'VCONT, '
      '   SERIEADVCONT, OBSADVCONT, COMPLEADVCONT, CEPADVCONT)'
      'values'
      
        '  (:CODADVCONT, :NOMEADVCONT, :EMAIADVCONT, :DATANASCADVCONT, :E' +
        'NDADVCONT, '
      
        '   :NUMEROADVCONT, :BAIRROADVCONT, :CIDADEADVCONT, :UFADVCONT, :' +
        'TELADVCONT, '
      
        '   :TELCELUADVCONT, :HOMEPAGEADVCONT, :OABADVCONT, :VLRHONORAADV' +
        'CONT, :SALARIOADVCONT, '
      
        '   :DATADMIADVCONT, :DATDEMIADVCONT, :ESPECIAADVCONT, :RGADVCONT' +
        ', :CPFADVCONT, '
      
        '   :CTPSADVCONT, :SERIEADVCONT, :OBSADVCONT, :COMPLEADVCONT, :CE' +
        'PADVCONT)')
    RefreshSQL.Strings = (
      'Select '
      '  CODADVCONT,'
      '  NOMEADVCONT,'
      '  EMAIADVCONT,'
      '  DATANASCADVCONT,'
      '  ENDADVCONT,'
      '  NUMEROADVCONT,'
      '  BAIRROADVCONT,'
      '  CIDADEADVCONT,'
      '  UFADVCONT,'
      '  TELADVCONT,'
      '  TELCELUADVCONT,'
      '  HOMEPAGEADVCONT,'
      '  OABADVCONT,'
      '  VLRHONORAADVCONT,'
      '  SALARIOADVCONT,'
      '  DATADMIADVCONT,'
      '  DATDEMIADVCONT,'
      '  ESPECIAADVCONT,'
      '  RGADVCONT,'
      '  CPFADVCONT,'
      '  CTPSADVCONT,'
      '  SERIEADVCONT,'
      '  OBSADVCONT,'
      '  COMPLEADVCONT,'
      '  CEPADVCONT'
      'from ADVOGADOCONTRAT '
      'where'
      '  CODADVCONT = :CODADVCONT')
    SelectSQL.Strings = (
      'select * from ADVOGADOCONTRAT')
    ModifySQL.Strings = (
      'update ADVOGADOCONTRAT'
      'set'
      '  CODADVCONT = :CODADVCONT,'
      '  NOMEADVCONT = :NOMEADVCONT,'
      '  EMAIADVCONT = :EMAIADVCONT,'
      '  DATANASCADVCONT = :DATANASCADVCONT,'
      '  ENDADVCONT = :ENDADVCONT,'
      '  NUMEROADVCONT = :NUMEROADVCONT,'
      '  BAIRROADVCONT = :BAIRROADVCONT,'
      '  CIDADEADVCONT = :CIDADEADVCONT,'
      '  UFADVCONT = :UFADVCONT,'
      '  TELADVCONT = :TELADVCONT,'
      '  TELCELUADVCONT = :TELCELUADVCONT,'
      '  HOMEPAGEADVCONT = :HOMEPAGEADVCONT,'
      '  OABADVCONT = :OABADVCONT,'
      '  VLRHONORAADVCONT = :VLRHONORAADVCONT,'
      '  SALARIOADVCONT = :SALARIOADVCONT,'
      '  DATADMIADVCONT = :DATADMIADVCONT,'
      '  DATDEMIADVCONT = :DATDEMIADVCONT,'
      '  ESPECIAADVCONT = :ESPECIAADVCONT,'
      '  RGADVCONT = :RGADVCONT,'
      '  CPFADVCONT = :CPFADVCONT,'
      '  CTPSADVCONT = :CTPSADVCONT,'
      '  SERIEADVCONT = :SERIEADVCONT,'
      '  OBSADVCONT = :OBSADVCONT,'
      '  COMPLEADVCONT = :COMPLEADVCONT,'
      '  CEPADVCONT = :CEPADVCONT'
      'where'
      '  CODADVCONT = :OLD_CODADVCONT')
    Left = 120
    Top = 112
    object DSetCadAdvogContCODADVCONT: TIntegerField
      FieldName = 'CODADVCONT'
      Origin = 'ADVOGADOCONTRAT.CODADVCONT'
      Required = True
      DisplayFormat = '00000'
    end
    object DSetCadAdvogContNOMEADVCONT: TIBStringField
      FieldName = 'NOMEADVCONT'
      Origin = 'ADVOGADOCONTRAT.NOMEADVCONT'
      Size = 40
    end
    object DSetCadAdvogContEMAIADVCONT: TIBStringField
      FieldName = 'EMAIADVCONT'
      Origin = 'ADVOGADOCONTRAT.EMAIADVCONT'
      Size = 30
    end
    object DSetCadAdvogContDATANASCADVCONT: TDateField
      FieldName = 'DATANASCADVCONT'
      Origin = 'ADVOGADOCONTRAT.DATANASCADVCONT'
      EditMask = '!99/99/0000;1;_'
    end
    object DSetCadAdvogContENDADVCONT: TIBStringField
      FieldName = 'ENDADVCONT'
      Origin = 'ADVOGADOCONTRAT.ENDADVCONT'
      Size = 40
    end
    object DSetCadAdvogContNUMEROADVCONT: TIBStringField
      FieldName = 'NUMEROADVCONT'
      Origin = 'ADVOGADOCONTRAT.NUMEROADVCONT'
      Size = 5
    end
    object DSetCadAdvogContBAIRROADVCONT: TIBStringField
      FieldName = 'BAIRROADVCONT'
      Origin = 'ADVOGADOCONTRAT.BAIRROADVCONT'
      Size = 30
    end
    object DSetCadAdvogContCIDADEADVCONT: TIBStringField
      FieldName = 'CIDADEADVCONT'
      Origin = 'ADVOGADOCONTRAT.CIDADEADVCONT'
      Size = 30
    end
    object DSetCadAdvogContUFADVCONT: TIBStringField
      FieldName = 'UFADVCONT'
      Origin = 'ADVOGADOCONTRAT.UFADVCONT'
      Size = 2
    end
    object DSetCadAdvogContTELADVCONT: TIBStringField
      FieldName = 'TELADVCONT'
      Origin = 'ADVOGADOCONTRAT.TELADVCONT'
      EditMask = '!\(99\)0000-0000;1;_'
      Size = 13
    end
    object DSetCadAdvogContTELCELUADVCONT: TIBStringField
      FieldName = 'TELCELUADVCONT'
      Origin = 'ADVOGADOCONTRAT.TELCELUADVCONT'
      EditMask = '!\(99\)0000-0000;1;_'
      Size = 13
    end
    object DSetCadAdvogContHOMEPAGEADVCONT: TIBStringField
      FieldName = 'HOMEPAGEADVCONT'
      Origin = 'ADVOGADOCONTRAT.HOMEPAGEADVCONT'
      Size = 40
    end
    object DSetCadAdvogContOABADVCONT: TIBStringField
      FieldName = 'OABADVCONT'
      Origin = 'ADVOGADOCONTRAT.OABADVCONT'
      Size = 10
    end
    object DSetCadAdvogContVLRHONORAADVCONT: TFloatField
      FieldName = 'VLRHONORAADVCONT'
      Origin = 'ADVOGADOCONTRAT.VLRHONORAADVCONT'
      currency = True
    end
    object DSetCadAdvogContSALARIOADVCONT: TFloatField
      FieldName = 'SALARIOADVCONT'
      Origin = 'ADVOGADOCONTRAT.SALARIOADVCONT'
      currency = True
    end
    object DSetCadAdvogContDATADMIADVCONT: TDateField
      FieldName = 'DATADMIADVCONT'
      Origin = 'ADVOGADOCONTRAT.DATADMIADVCONT'
      EditMask = '!99/99/0000;1;_'
    end
    object DSetCadAdvogContDATDEMIADVCONT: TDateField
      FieldName = 'DATDEMIADVCONT'
      Origin = 'ADVOGADOCONTRAT.DATDEMIADVCONT'
      EditMask = '!99/99/0000;1;_'
    end
    object DSetCadAdvogContESPECIAADVCONT: TIBStringField
      FieldName = 'ESPECIAADVCONT'
      Origin = 'ADVOGADOCONTRAT.ESPECIAADVCONT'
      Size = 30
    end
    object DSetCadAdvogContRGADVCONT: TIBStringField
      FieldName = 'RGADVCONT'
      Origin = 'ADVOGADOCONTRAT.RGADVCONT'
      Size = 10
    end
    object DSetCadAdvogContCPFADVCONT: TIBStringField
      FieldName = 'CPFADVCONT'
      Origin = 'ADVOGADOCONTRAT.CPFADVCONT'
      EditMask = '000\.000\.000-00;1;_'
      Size = 14
    end
    object DSetCadAdvogContCTPSADVCONT: TIBStringField
      FieldName = 'CTPSADVCONT'
      Origin = 'ADVOGADOCONTRAT.CTPSADVCONT'
      Size = 10
    end
    object DSetCadAdvogContSERIEADVCONT: TIBStringField
      FieldName = 'SERIEADVCONT'
      Origin = 'ADVOGADOCONTRAT.SERIEADVCONT'
      Size = 10
    end
    object DSetCadAdvogContOBSADVCONT: TMemoField
      FieldName = 'OBSADVCONT'
      Origin = 'ADVOGADOCONTRAT.OBSADVCONT'
      BlobType = ftMemo
      Size = 8
    end
    object DSetCadAdvogContCOMPLEADVCONT: TIBStringField
      FieldName = 'COMPLEADVCONT'
      Origin = 'ADVOGADOCONTRAT.COMPLEADVCONT'
      Size = 50
    end
    object DSetCadAdvogContCEPADVCONT: TIBStringField
      FieldName = 'CEPADVCONT'
      Origin = 'ADVOGADOCONTRAT.CEPADVCONT'
      EditMask = '00.000\-999;1;_'
      Size = 10
    end
  end
  object DSetProcesso: TIBDataSet
    Database = Base
    Transaction = Transaction
    BufferChunks = 1000
    CachedUpdates = False
    DeleteSQL.Strings = (
      'delete from PROCESSO'
      'where'
      '  COD_PROC = :OLD_COD_PROC')
    InsertSQL.Strings = (
      'insert into PROCESSO'
      
        '  (COD_PROC, NUMERO_PROC, PASTA_PROC, DATACAD_PROC, SITUACAO_PRO' +
        'C, VALOR_PROC, '
      
        '   TIPO_PROC, TIPOACAO_PROC, ADVOGADO_PROC, REUS_PROC, AUTORES_P' +
        'ROC, JUIZO_PROC, '
      
        '   CARTORIO_PROC, CLIENTE_PROC, PARTCONTRAT_PROC, OBS_PROC, ADVO' +
        'GADOCONT, '
      '   TESTEMUNHA_PROC)'
      'values'
      
        '  (:COD_PROC, :NUMERO_PROC, :PASTA_PROC, :DATACAD_PROC, :SITUACA' +
        'O_PROC, '
      
        '   :VALOR_PROC, :TIPO_PROC, :TIPOACAO_PROC, :ADVOGADO_PROC, :REU' +
        'S_PROC, '
      
        '   :AUTORES_PROC, :JUIZO_PROC, :CARTORIO_PROC, :CLIENTE_PROC, :P' +
        'ARTCONTRAT_PROC, '
      '   :OBS_PROC, :ADVOGADOCONT, :TESTEMUNHA_PROC)')
    RefreshSQL.Strings = (
      'Select '
      '  COD_PROC,'
      '  NUMERO_PROC,'
      '  PASTA_PROC,'
      '  DATACAD_PROC,'
      '  SITUACAO_PROC,'
      '  VALOR_PROC,'
      '  TIPO_PROC,'
      '  TIPOACAO_PROC,'
      '  ADVOGADO_PROC,'
      '  REUS_PROC,'
      '  AUTORES_PROC,'
      '  JUIZO_PROC,'
      '  CARTORIO_PROC,'
      '  CLIENTE_PROC,'
      '  PARTCONTRAT_PROC,'
      '  OBS_PROC,'
      '  ADVOGADOCONT,'
      '  TESTEMUNHA_PROC'
      'from PROCESSO '
      'where'
      '  COD_PROC = :COD_PROC')
    SelectSQL.Strings = (
      'select * from PROCESSO')
    ModifySQL.Strings = (
      'update PROCESSO'
      'set'
      '  COD_PROC = :COD_PROC,'
      '  NUMERO_PROC = :NUMERO_PROC,'
      '  PASTA_PROC = :PASTA_PROC,'
      '  DATACAD_PROC = :DATACAD_PROC,'
      '  SITUACAO_PROC = :SITUACAO_PROC,'
      '  VALOR_PROC = :VALOR_PROC,'
      '  TIPO_PROC = :TIPO_PROC,'
      '  TIPOACAO_PROC = :TIPOACAO_PROC,'
      '  ADVOGADO_PROC = :ADVOGADO_PROC,'
      '  REUS_PROC = :REUS_PROC,'
      '  AUTORES_PROC = :AUTORES_PROC,'
      '  JUIZO_PROC = :JUIZO_PROC,'
      '  CARTORIO_PROC = :CARTORIO_PROC,'
      '  CLIENTE_PROC = :CLIENTE_PROC,'
      '  PARTCONTRAT_PROC = :PARTCONTRAT_PROC,'
      '  OBS_PROC = :OBS_PROC,'
      '  ADVOGADOCONT = :ADVOGADOCONT,'
      '  TESTEMUNHA_PROC = :TESTEMUNHA_PROC'
      'where'
      '  COD_PROC = :OLD_COD_PROC')
    Left = 118
    Top = 258
    object DSetProcessoCOD_PROC: TIntegerField
      FieldName = 'COD_PROC'
      Origin = 'PROCESSO.COD_PROC'
      Required = True
      DisplayFormat = '00000'
    end
    object DSetProcessoNUMERO_PROC: TIBStringField
      FieldName = 'NUMERO_PROC'
      Origin = 'PROCESSO.NUMERO_PROC'
      Size = 10
    end
    object DSetProcessoPASTA_PROC: TIBStringField
      FieldName = 'PASTA_PROC'
      Origin = 'PROCESSO.PASTA_PROC'
      Size = 10
    end
    object DSetProcessoDATACAD_PROC: TDateField
      FieldName = 'DATACAD_PROC'
      Origin = 'PROCESSO.DATACAD_PROC'
      EditMask = '!99/99/0000;1;_'
    end
    object DSetProcessoSITUACAO_PROC: TIBStringField
      FieldName = 'SITUACAO_PROC'
      Origin = 'PROCESSO.SITUACAO_PROC'
      Size = 15
    end
    object DSetProcessoVALOR_PROC: TFloatField
      FieldName = 'VALOR_PROC'
      Origin = 'PROCESSO.VALOR_PROC'
      currency = True
    end
    object DSetProcessoTIPO_PROC: TIBStringField
      FieldName = 'TIPO_PROC'
      Origin = 'PROCESSO.TIPO_PROC'
      Size = 15
    end
    object DSetProcessoTIPOACAO_PROC: TIBStringField
      FieldName = 'TIPOACAO_PROC'
      Origin = 'PROCESSO.TIPOACAO_PROC'
    end
    object DSetProcessoADVOGADO_PROC: TIBStringField
      FieldName = 'ADVOGADO_PROC'
      Origin = 'PROCESSO.ADVOGADO_PROC'
      Size = 30
    end
    object DSetProcessoREUS_PROC: TIBStringField
      FieldName = 'REUS_PROC'
      Origin = 'PROCESSO.REUS_PROC'
      Size = 100
    end
    object DSetProcessoAUTORES_PROC: TIBStringField
      FieldName = 'AUTORES_PROC'
      Origin = 'PROCESSO.AUTORES_PROC'
      Size = 100
    end
    object DSetProcessoJUIZO_PROC: TIBStringField
      FieldName = 'JUIZO_PROC'
      Origin = 'PROCESSO.JUIZO_PROC'
      Size = 40
    end
    object DSetProcessoCARTORIO_PROC: TIBStringField
      FieldName = 'CARTORIO_PROC'
      Origin = 'PROCESSO.CARTORIO_PROC'
      Size = 40
    end
    object DSetProcessoCLIENTE_PROC: TIBStringField
      FieldName = 'CLIENTE_PROC'
      Origin = 'PROCESSO.CLIENTE_PROC'
      Size = 30
    end
    object DSetProcessoPARTCONTRAT_PROC: TIBStringField
      FieldName = 'PARTCONTRAT_PROC'
      Origin = 'PROCESSO.PARTCONTRAT_PROC'
      Size = 30
    end
    object DSetProcessoOBS_PROC: TMemoField
      FieldName = 'OBS_PROC'
      Origin = 'PROCESSO.OBS_PROC'
      BlobType = ftMemo
      Size = 8
    end
    object DSetProcessoADVOGADOCONT: TIBStringField
      FieldName = 'ADVOGADOCONT'
      Origin = 'PROCESSO.ADVOGADOCONT'
      Size = 30
    end
    object DSetProcessoTESTEMUNHA_PROC: TIBStringField
      FieldName = 'TESTEMUNHA_PROC'
      Origin = 'PROCESSO.TESTEMUNHA_PROC'
      Size = 50
    end
  end
  object DSetCadAdvog: TIBDataSet
    Database = Base
    Transaction = Transaction
    BufferChunks = 1000
    CachedUpdates = False
    DeleteSQL.Strings = (
      'delete from ADVOGADO'
      'where'
      '  COD_ADV = :OLD_COD_ADV')
    InsertSQL.Strings = (
      'insert into ADVOGADO'
      
        '  (COD_ADV, NOME_ADV, EMAI_ADV, DATANASC_ADV, END_ADV, NUMERO_AD' +
        'V, BAIRRO_ADV, '
      
        '   CIDADE_ADV, UF_ADV, TEL_ADV, TELCELU_ADV, HOMEPAGE_ADV, OAB_A' +
        'DV, VLRHONORA_ADV, '
      
        '   SALARIO_ADV, DATADMI_ADV, DATDEMI_ADV, ESPECIA_ADV, RG_ADV, C' +
        'PF_ADV, '
      '   CTPS_ADV, SERIE_ADV, OBS_ADV, COMPLE_ADV, CEP_ADV)'
      'values'
      
        '  (:COD_ADV, :NOME_ADV, :EMAI_ADV, :DATANASC_ADV, :END_ADV, :NUM' +
        'ERO_ADV, '
      
        '   :BAIRRO_ADV, :CIDADE_ADV, :UF_ADV, :TEL_ADV, :TELCELU_ADV, :H' +
        'OMEPAGE_ADV, '
      
        '   :OAB_ADV, :VLRHONORA_ADV, :SALARIO_ADV, :DATADMI_ADV, :DATDEM' +
        'I_ADV, '
      
        '   :ESPECIA_ADV, :RG_ADV, :CPF_ADV, :CTPS_ADV, :SERIE_ADV, :OBS_' +
        'ADV, :COMPLE_ADV, '
      '   :CEP_ADV)')
    RefreshSQL.Strings = (
      'Select '
      '  COD_ADV,'
      '  NOME_ADV,'
      '  EMAI_ADV,'
      '  DATANASC_ADV,'
      '  END_ADV,'
      '  NUMERO_ADV,'
      '  BAIRRO_ADV,'
      '  CIDADE_ADV,'
      '  UF_ADV,'
      '  TEL_ADV,'
      '  TELCELU_ADV,'
      '  HOMEPAGE_ADV,'
      '  OAB_ADV,'
      '  VLRHONORA_ADV,'
      '  SALARIO_ADV,'
      '  DATADMI_ADV,'
      '  DATDEMI_ADV,'
      '  ESPECIA_ADV,'
      '  RG_ADV,'
      '  CPF_ADV,'
      '  CTPS_ADV,'
      '  SERIE_ADV,'
      '  OBS_ADV,'
      '  COMPLE_ADV,'
      '  CEP_ADV'
      'from ADVOGADO '
      'where'
      '  COD_ADV = :COD_ADV')
    SelectSQL.Strings = (
      'select * from ADVOGADO')
    ModifySQL.Strings = (
      'update ADVOGADO'
      'set'
      '  COD_ADV = :COD_ADV,'
      '  NOME_ADV = :NOME_ADV,'
      '  EMAI_ADV = :EMAI_ADV,'
      '  DATANASC_ADV = :DATANASC_ADV,'
      '  END_ADV = :END_ADV,'
      '  NUMERO_ADV = :NUMERO_ADV,'
      '  BAIRRO_ADV = :BAIRRO_ADV,'
      '  CIDADE_ADV = :CIDADE_ADV,'
      '  UF_ADV = :UF_ADV,'
      '  TEL_ADV = :TEL_ADV,'
      '  TELCELU_ADV = :TELCELU_ADV,'
      '  HOMEPAGE_ADV = :HOMEPAGE_ADV,'
      '  OAB_ADV = :OAB_ADV,'
      '  VLRHONORA_ADV = :VLRHONORA_ADV,'
      '  SALARIO_ADV = :SALARIO_ADV,'
      '  DATADMI_ADV = :DATADMI_ADV,'
      '  DATDEMI_ADV = :DATDEMI_ADV,'
      '  ESPECIA_ADV = :ESPECIA_ADV,'
      '  RG_ADV = :RG_ADV,'
      '  CPF_ADV = :CPF_ADV,'
      '  CTPS_ADV = :CTPS_ADV,'
      '  SERIE_ADV = :SERIE_ADV,'
      '  OBS_ADV = :OBS_ADV,'
      '  COMPLE_ADV = :COMPLE_ADV,'
      '  CEP_ADV = :CEP_ADV'
      'where'
      '  COD_ADV = :OLD_COD_ADV')
    Left = 25
    Top = 110
    object DSetCadAdvogCOD_ADV: TIntegerField
      FieldName = 'COD_ADV'
      Origin = 'ADVOGADO.COD_ADV'
      Required = True
      DisplayFormat = '00000'
    end
    object DSetCadAdvogNOME_ADV: TIBStringField
      FieldName = 'NOME_ADV'
      Origin = 'ADVOGADO.NOME_ADV'
      Size = 40
    end
    object DSetCadAdvogEMAI_ADV: TIBStringField
      FieldName = 'EMAI_ADV'
      Origin = 'ADVOGADO.EMAI_ADV'
      Size = 30
    end
    object DSetCadAdvogDATANASC_ADV: TDateField
      FieldName = 'DATANASC_ADV'
      Origin = 'ADVOGADO.DATANASC_ADV'
      EditMask = '!99/99/0000;1;_'
    end
    object DSetCadAdvogEND_ADV: TIBStringField
      FieldName = 'END_ADV'
      Origin = 'ADVOGADO.END_ADV'
      Size = 40
    end
    object DSetCadAdvogNUMERO_ADV: TIBStringField
      FieldName = 'NUMERO_ADV'
      Origin = 'ADVOGADO.NUMERO_ADV'
      Size = 5
    end
    object DSetCadAdvogBAIRRO_ADV: TIBStringField
      FieldName = 'BAIRRO_ADV'
      Origin = 'ADVOGADO.BAIRRO_ADV'
      Size = 30
    end
    object DSetCadAdvogCIDADE_ADV: TIBStringField
      FieldName = 'CIDADE_ADV'
      Origin = 'ADVOGADO.CIDADE_ADV'
      Size = 30
    end
    object DSetCadAdvogUF_ADV: TIBStringField
      FieldName = 'UF_ADV'
      Origin = 'ADVOGADO.UF_ADV'
      Size = 2
    end
    object DSetCadAdvogTEL_ADV: TIBStringField
      FieldName = 'TEL_ADV'
      Origin = 'ADVOGADO.TEL_ADV'
      EditMask = '!\(99\)0000-0000;1;_'
      Size = 13
    end
    object DSetCadAdvogTELCELU_ADV: TIBStringField
      FieldName = 'TELCELU_ADV'
      Origin = 'ADVOGADO.TELCELU_ADV'
      EditMask = '!\(99\)0000-0000;1;_'
      Size = 13
    end
    object DSetCadAdvogHOMEPAGE_ADV: TIBStringField
      FieldName = 'HOMEPAGE_ADV'
      Origin = 'ADVOGADO.HOMEPAGE_ADV'
      Size = 40
    end
    object DSetCadAdvogOAB_ADV: TIBStringField
      FieldName = 'OAB_ADV'
      Origin = 'ADVOGADO.OAB_ADV'
      Size = 10
    end
    object DSetCadAdvogVLRHONORA_ADV: TFloatField
      FieldName = 'VLRHONORA_ADV'
      Origin = 'ADVOGADO.VLRHONORA_ADV'
      currency = True
    end
    object DSetCadAdvogSALARIO_ADV: TFloatField
      FieldName = 'SALARIO_ADV'
      Origin = 'ADVOGADO.SALARIO_ADV'
      currency = True
    end
    object DSetCadAdvogDATADMI_ADV: TDateField
      FieldName = 'DATADMI_ADV'
      Origin = 'ADVOGADO.DATADMI_ADV'
      EditMask = '!99/99/0000;1;_'
    end
    object DSetCadAdvogDATDEMI_ADV: TDateField
      FieldName = 'DATDEMI_ADV'
      Origin = 'ADVOGADO.DATDEMI_ADV'
      EditMask = '!99/99/0000;1;_'
    end
    object DSetCadAdvogESPECIA_ADV: TIBStringField
      FieldName = 'ESPECIA_ADV'
      Origin = 'ADVOGADO.ESPECIA_ADV'
      Size = 30
    end
    object DSetCadAdvogRG_ADV: TIBStringField
      FieldName = 'RG_ADV'
      Origin = 'ADVOGADO.RG_ADV'
      Size = 10
    end
    object DSetCadAdvogCPF_ADV: TIBStringField
      FieldName = 'CPF_ADV'
      Origin = 'ADVOGADO.CPF_ADV'
      EditMask = '000\.000\.000-00;1;_'
      Size = 14
    end
    object DSetCadAdvogCTPS_ADV: TIBStringField
      FieldName = 'CTPS_ADV'
      Origin = 'ADVOGADO.CTPS_ADV'
      Size = 10
    end
    object DSetCadAdvogSERIE_ADV: TIBStringField
      FieldName = 'SERIE_ADV'
      Origin = 'ADVOGADO.SERIE_ADV'
      Size = 10
    end
    object DSetCadAdvogOBS_ADV: TMemoField
      FieldName = 'OBS_ADV'
      Origin = 'ADVOGADO.OBS_ADV'
      BlobType = ftMemo
      Size = 8
    end
    object DSetCadAdvogCOMPLE_ADV: TIBStringField
      FieldName = 'COMPLE_ADV'
      Origin = 'ADVOGADO.COMPLE_ADV'
      Size = 50
    end
    object DSetCadAdvogCEP_ADV: TIBStringField
      FieldName = 'CEP_ADV'
      Origin = 'ADVOGADO.CEP_ADV'
      EditMask = '00.000\-999;1;_'
      Size = 10
    end
  end
end
