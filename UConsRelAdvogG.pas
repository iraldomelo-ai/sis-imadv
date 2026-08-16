unit UConsRelAdvogG;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, DB, IBCustomDataSet, IBQuery, URelAdvogG;

type
  TFrmConsRelAdvogG = class(TForm)
    Visualizar: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    IBQuery1: TIBQuery;
    IBQuery1COD_ADV: TIntegerField;
    IBQuery1NOME_ADV: TIBStringField;
    IBQuery1EMAI_ADV: TIBStringField;
    IBQuery1DATANASC_ADV: TDateField;
    IBQuery1END_ADV: TIBStringField;
    IBQuery1NUMERO_ADV: TIBStringField;
    IBQuery1BAIRRO_ADV: TIBStringField;
    IBQuery1CIDADE_ADV: TIBStringField;
    IBQuery1UF_ADV: TIBStringField;
    IBQuery1TEL_ADV: TIBStringField;
    IBQuery1TELCELU_ADV: TIBStringField;
    IBQuery1HOMEPAGE_ADV: TIBStringField;
    IBQuery1OAB_ADV: TIBStringField;
    IBQuery1VLRHONORA_ADV: TFloatField;
    IBQuery1SALARIO_ADV: TFloatField;
    IBQuery1DATADMI_ADV: TDateField;
    IBQuery1DATDEMI_ADV: TDateField;
    IBQuery1ESPECIA_ADV: TIBStringField;
    IBQuery1RG_ADV: TIBStringField;
    IBQuery1CPF_ADV: TIBStringField;
    IBQuery1CTPS_ADV: TIBStringField;
    IBQuery1SERIE_ADV: TIBStringField;
    IBQuery1OBS_ADV: TMemoField;
    IBQuery1COMPLE_ADV: TIBStringField;
    IBQuery1CEP_ADV: TIBStringField;
    procedure VisualizarClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmConsRelAdvogG: TFrmConsRelAdvogG;

implementation

uses UDm1;

{$R *.dfm}

procedure TFrmConsRelAdvogG.VisualizarClick(Sender: TObject);
begin
IBQuery1.Close;
IBQuery1.SQL.Clear;
IBQuery1.SQL.Add('Select * From Advogado');
IBQuery1.Open;
FrmRelAdvogG.QuickRep1.Preview;

end;

procedure TFrmConsRelAdvogG.BitBtn2Click(Sender: TObject);
begin
IBQuery1.Close;
IBQuery1.SQL.Clear;
IBQuery1.SQL.Add('Select * From Advogado');
IBQuery1.Open;
FrmRelAdvogG.QuickRep1.Print;
end;

procedure TFrmConsRelAdvogG.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
IBQuery1.Close;
Dm1.Transaction.Active := False;
end;

procedure TFrmConsRelAdvogG.BitBtn3Click(Sender: TObject);
begin
Close;
end;

end.
