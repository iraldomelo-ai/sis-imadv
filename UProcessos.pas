unit UProcessos;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, Buttons, DBCtrls, DB, Mask, IBCustomDataSet;

type
  TFrmProcessos = class(TForm)
    Panel1: TPanel;
    BtNovo: TSpeedButton;
    BtEditar: TSpeedButton;
    BtSalvar: TSpeedButton;
    BtCancelar: TSpeedButton;
    BtExcluir: TSpeedButton;
    BtAnterior: TSpeedButton;
    BtProximo: TSpeedButton;
    BtSair: TSpeedButton;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Codigo: TDBEdit;
    DataSource1: TDataSource;
    Label2: TLabel;
    Nprocesso: TDBEdit;
    Label3: TLabel;
    Npasta: TDBEdit;
    Label4: TLabel;
    DataInclusao: TDBEdit;
    Label5: TLabel;
    Label6: TLabel;
    Valor: TDBEdit;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Reus: TDBEdit;
    Label11: TLabel;
    Autores: TDBEdit;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Testemunha: TDBEdit;
    Label16: TLabel;
    Label17: TLabel;
    Obs: TDBMemo;
    Label18: TLabel;
    ComboBoxSituacao: TDBComboBox;
    ComboBoxTipo: TDBComboBox;
    DSetTipoAcao: TIBDataSet;
    DSourceTipoAcao: TDataSource;
    DSetTipoAcaoCOD_ACAO: TIntegerField;
    DSetTipoAcaoDESC_ACAO: TIBStringField;
    LookupComboTipoAcao: TDBLookupComboBox;
    LookupComboAdvProcesso: TDBLookupComboBox;
    DSourceAdvProcesso: TDataSource;
    DSetAdvProcesso: TIBDataSet;
    DSetAdvProcessoCOD_ADV: TIntegerField;
    DSetAdvProcessoNOME_ADV: TIBStringField;
    DSetAdvProcessoEMAI_ADV: TIBStringField;
    DSetAdvProcessoDATANASC_ADV: TDateField;
    DSetAdvProcessoEND_ADV: TIBStringField;
    DSetAdvProcessoNUMERO_ADV: TIBStringField;
    DSetAdvProcessoCOMPLE_ADV: TIBStringField;
    DSetAdvProcessoBAIRRO_ADV: TIBStringField;
    DSetAdvProcessoCIDADE_ADV: TIBStringField;
    DSetAdvProcessoUF_ADV: TIBStringField;
    DSetAdvProcessoCEP_ADV: TIBStringField;
    DSetAdvProcessoTEL_ADV: TIBStringField;
    DSetAdvProcessoTELCELU_ADV: TIBStringField;
    DSetAdvProcessoHOMEPAGE_ADV: TIBStringField;
    DSetAdvProcessoOAB_ADV: TIBStringField;
    DSetAdvProcessoVLRHONORA_ADV: TFloatField;
    DSetAdvProcessoSALARIO_ADV: TFloatField;
    DSetAdvProcessoDATADMI_ADV: TDateField;
    DSetAdvProcessoDATDEMI_ADV: TDateField;
    DSetAdvProcessoESPECIA_ADV: TIBStringField;
    DSetAdvProcessoRG_ADV: TIBStringField;
    DSetAdvProcessoCPF_ADV: TIBStringField;
    DSetAdvProcessoCTPS_ADV: TIBStringField;
    DSetAdvProcessoSERIE_ADV: TIBStringField;
    DSetAdvProcessoOBS_ADV: TMemoField;
    DSetAdvContrat: TIBDataSet;
    DSourceAdvcontrat: TDataSource;
    DSetAdvContratCODADVCONT: TIntegerField;
    DSetAdvContratNOMEADVCONT: TIBStringField;
    DSetAdvContratEMAIADVCONT: TIBStringField;
    DSetAdvContratDATANASCADVCONT: TDateField;
    DSetAdvContratENDADVCONT: TIBStringField;
    DSetAdvContratNUMEROADVCONT: TIBStringField;
    DSetAdvContratCOMPLEADVCONT: TIBStringField;
    DSetAdvContratBAIRROADVCONT: TIBStringField;
    DSetAdvContratCIDADEADVCONT: TIBStringField;
    DSetAdvContratUFADVCONT: TIBStringField;
    DSetAdvContratCEPADVCONT: TIBStringField;
    DSetAdvContratTELADVCONT: TIBStringField;
    DSetAdvContratTELCELUADVCONT: TIBStringField;
    DSetAdvContratHOMEPAGEADVCONT: TIBStringField;
    DSetAdvContratOABADVCONT: TIBStringField;
    DSetAdvContratVLRHONORAADVCONT: TFloatField;
    DSetAdvContratSALARIOADVCONT: TFloatField;
    DSetAdvContratDATADMIADVCONT: TDateField;
    DSetAdvContratDATDEMIADVCONT: TDateField;
    DSetAdvContratESPECIAADVCONT: TIBStringField;
    DSetAdvContratRGADVCONT: TIBStringField;
    DSetAdvContratCPFADVCONT: TIBStringField;
    DSetAdvContratCTPSADVCONT: TIBStringField;
    DSetAdvContratSERIEADVCONT: TIBStringField;
    DSetAdvContratOBSADVCONT: TMemoField;
    LookupComboAdvContrat: TDBLookupComboBox;
    LookupComboJuizo: TDBLookupComboBox;
    DSetJuizo: TIBDataSet;
    DSourceJuizo: TDataSource;
    DSetJuizoCOD_JUIZO: TIntegerField;
    DSetJuizoDESC_JUIZO: TIBStringField;
    DSetJuizoEND_JUIZO: TIBStringField;
    DSetJuizoFONE_JUIZO: TIBStringField;
    DSetJuizoCONTAT_JUIZO: TIBStringField;
    DSetCartorio: TIBDataSet;
    DSourceCartorio: TDataSource;
    DSetCartorioCOD_CART: TIntegerField;
    DSetCartorioDESCRI_CART: TIBStringField;
    DSetCartorioEND_CART: TIBStringField;
    DSetCartorioFONE_CART: TIBStringField;
    DSetCartorioCONTAT_CART: TIBStringField;
    LookupComboCartorio: TDBLookupComboBox;
    DSetCliente: TIBDataSet;
    DSourceCliente: TDataSource;
    LookupComboCliente: TDBLookupComboBox;
    DSetClienteCOD_CLI: TIntegerField;
    DSetClienteNOME_CLI: TIBStringField;
    DSetClienteDATACAD_CLI: TDateField;
    DSetClienteCONHEPOR_CLI: TIBStringField;
    DSetClienteEMAIL_CLI: TIBStringField;
    DSetClienteNASCIONAL_CLI: TIBStringField;
    DSetClienteSEXO_CLI: TIBStringField;
    DSetClienteESTCIVIL_CLI: TIBStringField;
    DSetClientePROF_CLI: TIBStringField;
    DSetClienteDATNASC_CLI: TDateField;
    DSetClienteTELEFCOMERC_CLI: TIBStringField;
    DSetClienteRAMALCOMERC_CLI: TIBStringField;
    DSetClienteFAXCOMERC_CLI: TIBStringField;
    DSetClienteTELEF_CLI: TIBStringField;
    DSetClienteCELU_CLI: TIBStringField;
    DSetClienteRG_CLI: TIBStringField;
    DSetClienteCPF_CLI: TIBStringField;
    DSetClienteCTPS_CLI: TIBStringField;
    DSetClienteSERIE_CLI: TIBStringField;
    DSetClientePIS_CLI: TIBStringField;
    DSetClienteEND_CLI: TIBStringField;
    DSetClienteNUMERO_CLI: TIBStringField;
    DSetClienteCIDADE_CLI: TIBStringField;
    DSetClienteUF_CLI: TIBStringField;
    DSetClienteCEP_CLI: TIBStringField;
    DSetClienteBAIRRO_CLI: TIBStringField;
    DSetClienteCOMPLE_CLI: TIBStringField;
    DSetClienteRAZSOC_CLI: TIBStringField;
    DSetClienteNOMEFANT_CLI: TIBStringField;
    DSetClienteCNPJ_CLI: TIBStringField;
    DSetClienteINSCEST_CLI: TIBStringField;
    DSetClienteOBS_CLI: TMemoField;
    DSetPContrat: TIBDataSet;
    DSourcePContrat: TDataSource;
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
    LookupComboPContrat: TDBLookupComboBox;
    procedure BtSairClick(Sender: TObject);
    procedure BtNovoClick(Sender: TObject);
    procedure BtEditarClick(Sender: TObject);
    procedure BtSalvarClick(Sender: TObject);
    procedure BtCancelarClick(Sender: TObject);
    procedure BtExcluirClick(Sender: TObject);
    procedure BtAnteriorClick(Sender: TObject);
    procedure BtProximoClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmProcessos: TFrmProcessos;

implementation

uses UDm1;

{$R *.dfm}

procedure TFrmProcessos.BtSairClick(Sender: TObject);
begin
Close;
end;

procedure TFrmProcessos.BtNovoClick(Sender: TObject);
Var N : Integer;
begin
Dm1.DSetProcesso.First;
If Dm1.DSetProcesso.FieldCount = 0 Then
N := 1
Else
Begin
Dm1.DSetProcesso.Last;
N := Dm1.DSetProcessoCOD_PROC.AsInteger + 1;
end;
BtNovo.Enabled := False;
BtEditar.Enabled := False;
BtSalvar.Enabled := True;
BtCancelar.Enabled := True;
BtExcluir.Enabled := False;
BtAnterior.Enabled := False;
BtProximo.Enabled := False;
BtSair.Enabled := False;
GroupBox1.Enabled := True;
Dm1.DSetProcesso.Insert;
Dm1.DSetProcessoCOD_PROC.AsInteger := N;
Dm1.DSetProcessoDATACAD_PROC.Value := Date;
Nprocesso.SetFocus;
End;


procedure TFrmProcessos.BtEditarClick(Sender: TObject);
begin
BtNovo.Enabled := False;
BtEditar.Enabled := False;
BtSalvar.Enabled := True;
BtCancelar.Enabled := True;
BtExcluir.Enabled := False;
BtAnterior.Enabled := False;
BtProximo.Enabled := False;
BtSair.Enabled := False;
GroupBox1.Enabled := True;
Nprocesso.SetFocus;
Dm1.DSetProcesso.Edit;
end;


procedure TFrmProcessos.BtSalvarClick(Sender: TObject);
begin
BtNovo.Enabled := True;
BtEditar.Enabled := True;
BtSalvar.Enabled := False;
BtCancelar.Enabled := False;
BtExcluir.Enabled := True;
BtAnterior.Enabled := True;
BtProximo.Enabled := True;
BtSair.Enabled := True;
GroupBox1.Enabled := False;
Dm1.DSetProcesso.Post;

end;

procedure TFrmProcessos.BtCancelarClick(Sender: TObject);
begin
BtNovo.Enabled := True;
BtEditar.Enabled := True;
BtSalvar.Enabled := False;
BtCancelar.Enabled := True;
BtExcluir.Enabled := True;
BtAnterior.Enabled := True;
BtProximo.Enabled := True;
BtSair.Enabled := True;
GroupBox1.Enabled := False;
Dm1.DSetProcesso.Cancel;
end;

procedure TFrmProcessos.BtExcluirClick(Sender: TObject);
begin
If MessageDlg('Atenção !!! Confirma Exclusão do Registro ?',MtConfirmation,[MbYes,MBNo],0) = MrYes Then
Begin
Dm1.DSetProcesso.Delete;
BtNovo.Enabled := True;
BtEditar.Enabled := True;
BtSalvar.Enabled := False;
BtCancelar.Enabled := False;
BtExcluir.Enabled := True;
BtAnterior.Enabled := True;
BtProximo.Enabled := True;
BtSair.Enabled := True;
GroupBox1.Enabled := False;
end;
If Dm1.DSetProcesso.RecordCount = 0 Then
Begin
BtExcluir.Enabled := False;
end;
 end;


procedure TFrmProcessos.BtAnteriorClick(Sender: TObject);
begin
Dm1.DSetProcesso.Prior;
end;

procedure TFrmProcessos.BtProximoClick(Sender: TObject);
begin
Dm1.DSetProcesso.Next;
end;

procedure TFrmProcessos.FormActivate(Sender: TObject);
begin
Dm1.Transaction.StartTransaction;
Dm1.DSetProcesso.Open;
DSetTipoAcao.Open;
DSetAdvContrat.Open;
DSetAdvProcesso.Open;
DSetJuizo.Open;
DsetCartorio.Open;
DsetCliente.Open;
DsetPContrat.Open;
end;

procedure TFrmProcessos.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
Dm1.DSetProcesso.Close;
DSetAdvProcesso.Close;
DSetTipoAcao.Close;
DSetAdvContrat.Close;
DSetJuizo.Close;
DsetCartorio.Close;
DsetCliente.Close;
DsetPContrat.Close;
Dm1.Transaction.Commit;
end;

end.
