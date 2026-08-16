unit UConsRelCliG;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, DB, IBCustomDataSet, IBQuery, URelClienteG,
  Grids, DBGrids;

type
  TFrmConsRelCliG = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    IBQueryG: TIBQuery;
    IBQueryGCOD_CLI: TIntegerField;
    IBQueryGNOME_CLI: TIBStringField;
    IBQueryGDATACAD_CLI: TDateField;
    IBQueryGCONHEPOR_CLI: TIBStringField;
    IBQueryGEMAIL_CLI: TIBStringField;
    IBQueryGNASCIONAL_CLI: TIBStringField;
    IBQueryGSEXO_CLI: TIBStringField;
    IBQueryGESTCIVIL_CLI: TIBStringField;
    IBQueryGPROF_CLI: TIBStringField;
    IBQueryGDATNASC_CLI: TDateField;
    IBQueryGTELEFCOMERC_CLI: TIBStringField;
    IBQueryGRAMALCOMERC_CLI: TIBStringField;
    IBQueryGFAXCOMERC_CLI: TIBStringField;
    IBQueryGTELEF_CLI: TIBStringField;
    IBQueryGCELU_CLI: TIBStringField;
    IBQueryGRG_CLI: TIBStringField;
    IBQueryGCPF_CLI: TIBStringField;
    IBQueryGCTPS_CLI: TIBStringField;
    IBQueryGSERIE_CLI: TIBStringField;
    IBQueryGPIS_CLI: TIBStringField;
    IBQueryGEND_CLI: TIBStringField;
    IBQueryGNUMERO_CLI: TIBStringField;
    IBQueryGCIDADE_CLI: TIBStringField;
    IBQueryGUF_CLI: TIBStringField;
    IBQueryGCEP_CLI: TIBStringField;
    IBQueryGBAIRRO_CLI: TIBStringField;
    IBQueryGRAZSOC_CLI: TIBStringField;
    IBQueryGNOMEFANT_CLI: TIBStringField;
    IBQueryGINSCEST_CLI: TIBStringField;
    IBQueryGOBS_CLI: TMemoField;
    IBQueryGCNPJ_CLI: TIBStringField;
    IBQueryGCOMPLE_CLI: TIBStringField;
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmConsRelCliG: TFrmConsRelCliG;

implementation

uses UDm1;

{$R *.dfm}

procedure TFrmConsRelCliG.BitBtn1Click(Sender: TObject);
begin
IBQueryG.Close;
IBQueryG.SQL.Clear;
IBQueryG.SQL.Add('Select * From Cliente');
IBQueryG.Open;
FrmRelClienteG.QrCliG.Preview;
end;

procedure TFrmConsRelCliG.BitBtn3Click(Sender: TObject);
begin
Close;
end;

procedure TFrmConsRelCliG.BitBtn2Click(Sender: TObject);
begin
IBQueryG.Close;
IBQueryG.SQL.Clear;
IBQueryG.SQL.Add('Select * From Cliente');
IBQueryG.Open;
FrmRelClienteG.QrCliG.Print;
end;

procedure TFrmConsRelCliG.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
IBQueryG.Close;
Dm1.Transaction.Active := False;
end;

end.
