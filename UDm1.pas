unit UDm1;

interface

uses
  SysUtils, Classes, DB, IBCustomDataSet, IBDatabase, IBQuery;

type
  TDM1 = class(TDataModule)
    Transaction: TIBTransaction;
    Base: TIBDatabase;
    DSetClassCli: TIBDataSet;
    DSetClassCliCOD_CLASSICLI: TIntegerField;
    DSetClassCliDESCRICAO_CLASSICLI: TIBStringField;
    DSetEspecAdv: TIBDataSet;
    DSetEspecAdvCOD_ESPECADVOG: TIntegerField;
    DSetEspecAdvDESCRI_ESPECADVOG: TIBStringField;
    DSetCartorio: TIBDataSet;
    DSetCartorioCOD_CART: TIntegerField;
    DSetCartorioDESCRI_CART: TIBStringField;
    DSetCartorioEND_CART: TIBStringField;
    DSetCartorioFONE_CART: TIBStringField;
    DSetCartorioCONTAT_CART: TIBStringField;
    DSetJuizo: TIBDataSet;
    DSetJuizoCOD_JUIZO: TIntegerField;
    DSetJuizoDESC_JUIZO: TIBStringField;
    DSetJuizoEND_JUIZO: TIBStringField;
    DSetJuizoFONE_JUIZO: TIBStringField;
    DSetJuizoCONTAT_JUIZO: TIBStringField;
    DSetAcoes: TIBDataSet;
    DSetAcoesCOD_ACAO: TIntegerField;
    DSetAcoesDESC_ACAO: TIBStringField;
    DSetPContrat: TIBDataSet;
    DSetPContratCOD_CONTRA: TIntegerField;
    DSetPContratPESSOA_CONTRA: TIBStringField;
    DSetPContratINSCEST_CONTRA: TIBStringField;
    DSetPContratNOME_CONTRA: TIBStringField;
    DSetPContratEND_CONTRA: TIBStringField;
    DSetPContratBAIRRO_CONTRA: TIBStringField;
    DSetPContratCEP_CONTRA: TIBStringField;
    DSetPContratRG_CONTRA: TIBStringField;
    DSetPContratCPF_CONTRA: TIBStringField;
    DSetPContratFAX_CONTRA: TIBStringField;
    DSetPContratFONE_CONTRA: TIBStringField;
    DSetPContratDATANASC_CONTRA: TDateField;
    DSetPContratCIDADE_CONTRA: TIBStringField;
    DSetPContratUF_CONTRA: TIBStringField;
    DSetPContratOBS_CONTRA: TMemoField;
    DSetPContratCNPJ_CONTRA: TIBStringField;
    DSetAcomp: TIBDataSet;
    DSetAcompCODAC: TIntegerField;
    DSetAcompCODACPROC: TIntegerField;
    DSetAcompLOCALTRAN: TIBStringField;
    DSetAcompPASTAPROC: TIntegerField;
    DSetAcompDATAPROC: TDateField;
    DSetAcompCLIENTEPROC: TIBStringField;
    DSetAcompADVOGADO: TIBStringField;
    DSetAcompDATAAC: TDateField;
    DSetAcompHORARIOAC: TIBStringField;
    DSetAcompDESCRICAOAC: TIBStringField;
    DSetAgenda: TIBDataSet;
    DSetAgendaCODIGO: TIntegerField;
    DSetAgendaNOME: TIBStringField;
    DSetAgendaDATA: TDateField;
    DSetAgendaHORA: TIBStringField;
    DSetAgendaFONE: TIBStringField;
    DSetAgendaCELULAR: TIBStringField;
    DSetAgendaEMAIL: TIBStringField;
    DSetAgendaASSUNTO: TIBStringField;
    DSetContApag: TIBDataSet;
    DSetContApagCODAPAGAR: TIntegerField;
    DSetContApagDATEMISSAO: TDateField;
    DSetContApagDATVENC: TDateField;
    DSetContApagTIPO: TIBStringField;
    DSetContApagNUMERO: TIBStringField;
    DSetContApagCLIENTE: TIBStringField;
    DSetContApagVALOR: TFloatField;
    DSetContApagDATALIQUIDA: TDateField;
    DSetContApagVALORPAGO: TFloatField;
    DSetContApagPORTADOR: TIBStringField;
    DSetContApagSITUACAO: TIBStringField;
    DSetContApagHISTORICO: TIBStringField;
    DSetContAreceb: TIBDataSet;
    DSetContArecebCODRECEB: TIntegerField;
    DSetContArecebDATEMISSAO: TDateField;
    DSetContArecebDATVENC: TDateField;
    DSetContArecebTIPO: TIBStringField;
    DSetContArecebNUMERO: TIBStringField;
    DSetContArecebCLIENTE: TIBStringField;
    DSetContArecebVALOR: TFloatField;
    DSetContArecebDATALIQUIDA: TDateField;
    DSetContArecebVALORPAGO: TFloatField;
    DSetContArecebPORTADOR: TIBStringField;
    DSetContArecebSITUACAO: TIBStringField;
    DSetContArecebPARCELA: TIBStringField;
    DSetContArecebHISTORICO: TIBStringField;
    DSetClient: TIBDataSet;
    DSetClientCOD_CLI: TIntegerField;
    DSetClientNOME_CLI: TIBStringField;
    DSetClientDATACAD_CLI: TDateField;
    DSetClientCONHEPOR_CLI: TIBStringField;
    DSetClientEMAIL_CLI: TIBStringField;
    DSetClientNASCIONAL_CLI: TIBStringField;
    DSetClientSEXO_CLI: TIBStringField;
    DSetClientESTCIVIL_CLI: TIBStringField;
    DSetClientPROF_CLI: TIBStringField;
    DSetClientDATNASC_CLI: TDateField;
    DSetClientTELEFCOMERC_CLI: TIBStringField;
    DSetClientRAMALCOMERC_CLI: TIBStringField;
    DSetClientFAXCOMERC_CLI: TIBStringField;
    DSetClientTELEF_CLI: TIBStringField;
    DSetClientCELU_CLI: TIBStringField;
    DSetClientRG_CLI: TIBStringField;
    DSetClientCPF_CLI: TIBStringField;
    DSetClientCTPS_CLI: TIBStringField;
    DSetClientSERIE_CLI: TIBStringField;
    DSetClientPIS_CLI: TIBStringField;
    DSetClientEND_CLI: TIBStringField;
    DSetClientNUMERO_CLI: TIBStringField;
    DSetClientCIDADE_CLI: TIBStringField;
    DSetClientUF_CLI: TIBStringField;
    DSetClientCEP_CLI: TIBStringField;
    DSetClientBAIRRO_CLI: TIBStringField;
    DSetClientRAZSOC_CLI: TIBStringField;
    DSetClientNOMEFANT_CLI: TIBStringField;
    DSetClientINSCEST_CLI: TIBStringField;
    DSetClientOBS_CLI: TMemoField;
    DSetClientCNPJ_CLI: TIBStringField;
    DSetClientCOMPLE_CLI: TIBStringField;
    DSetCadAdvogCont: TIBDataSet;
    DSetCadAdvogContCODADVCONT: TIntegerField;
    DSetCadAdvogContNOMEADVCONT: TIBStringField;
    DSetCadAdvogContEMAIADVCONT: TIBStringField;
    DSetCadAdvogContDATANASCADVCONT: TDateField;
    DSetCadAdvogContENDADVCONT: TIBStringField;
    DSetCadAdvogContNUMEROADVCONT: TIBStringField;
    DSetCadAdvogContBAIRROADVCONT: TIBStringField;
    DSetCadAdvogContCIDADEADVCONT: TIBStringField;
    DSetCadAdvogContUFADVCONT: TIBStringField;
    DSetCadAdvogContTELADVCONT: TIBStringField;
    DSetCadAdvogContTELCELUADVCONT: TIBStringField;
    DSetCadAdvogContHOMEPAGEADVCONT: TIBStringField;
    DSetCadAdvogContOABADVCONT: TIBStringField;
    DSetCadAdvogContVLRHONORAADVCONT: TFloatField;
    DSetCadAdvogContSALARIOADVCONT: TFloatField;
    DSetCadAdvogContDATADMIADVCONT: TDateField;
    DSetCadAdvogContDATDEMIADVCONT: TDateField;
    DSetCadAdvogContESPECIAADVCONT: TIBStringField;
    DSetCadAdvogContRGADVCONT: TIBStringField;
    DSetCadAdvogContCPFADVCONT: TIBStringField;
    DSetCadAdvogContCTPSADVCONT: TIBStringField;
    DSetCadAdvogContSERIEADVCONT: TIBStringField;
    DSetCadAdvogContOBSADVCONT: TMemoField;
    DSetCadAdvogContCOMPLEADVCONT: TIBStringField;
    DSetCadAdvogContCEPADVCONT: TIBStringField;
    DSetProcesso: TIBDataSet;
    DSetProcessoCOD_PROC: TIntegerField;
    DSetProcessoNUMERO_PROC: TIBStringField;
    DSetProcessoPASTA_PROC: TIBStringField;
    DSetProcessoDATACAD_PROC: TDateField;
    DSetProcessoSITUACAO_PROC: TIBStringField;
    DSetProcessoVALOR_PROC: TFloatField;
    DSetProcessoTIPO_PROC: TIBStringField;
    DSetProcessoTIPOACAO_PROC: TIBStringField;
    DSetProcessoADVOGADO_PROC: TIBStringField;
    DSetProcessoREUS_PROC: TIBStringField;
    DSetProcessoAUTORES_PROC: TIBStringField;
    DSetProcessoJUIZO_PROC: TIBStringField;
    DSetProcessoCARTORIO_PROC: TIBStringField;
    DSetProcessoCLIENTE_PROC: TIBStringField;
    DSetProcessoPARTCONTRAT_PROC: TIBStringField;
    DSetProcessoOBS_PROC: TMemoField;
    DSetProcessoADVOGADOCONT: TIBStringField;
    DSetProcessoTESTEMUNHA_PROC: TIBStringField;
    DSetCadAdvog: TIBDataSet;
    DSetCadAdvogCOD_ADV: TIntegerField;
    DSetCadAdvogNOME_ADV: TIBStringField;
    DSetCadAdvogEMAI_ADV: TIBStringField;
    DSetCadAdvogDATANASC_ADV: TDateField;
    DSetCadAdvogEND_ADV: TIBStringField;
    DSetCadAdvogNUMERO_ADV: TIBStringField;
    DSetCadAdvogBAIRRO_ADV: TIBStringField;
    DSetCadAdvogCIDADE_ADV: TIBStringField;
    DSetCadAdvogUF_ADV: TIBStringField;
    DSetCadAdvogTEL_ADV: TIBStringField;
    DSetCadAdvogTELCELU_ADV: TIBStringField;
    DSetCadAdvogHOMEPAGE_ADV: TIBStringField;
    DSetCadAdvogOAB_ADV: TIBStringField;
    DSetCadAdvogVLRHONORA_ADV: TFloatField;
    DSetCadAdvogSALARIO_ADV: TFloatField;
    DSetCadAdvogDATADMI_ADV: TDateField;
    DSetCadAdvogDATDEMI_ADV: TDateField;
    DSetCadAdvogESPECIA_ADV: TIBStringField;
    DSetCadAdvogRG_ADV: TIBStringField;
    DSetCadAdvogCPF_ADV: TIBStringField;
    DSetCadAdvogCTPS_ADV: TIBStringField;
    DSetCadAdvogSERIE_ADV: TIBStringField;
    DSetCadAdvogOBS_ADV: TMemoField;
    DSetCadAdvogCOMPLE_ADV: TIBStringField;
    DSetCadAdvogCEP_ADV: TIBStringField;
    procedure DSetContApagNewRecord(DataSet: TDataSet);
    procedure DSetContArecebNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DM1: TDM1;

implementation

{$R *.dfm}

procedure TDM1.DSetContApagNewRecord(DataSet: TDataSet);
begin
DsetContApagSituacao.Value := 'Em Aberto !';
end;

procedure TDM1.DSetContArecebNewRecord(DataSet: TDataSet);
begin
DsetContaRecebSituacao.Value := 'Em Aberto !';
end;

end.
