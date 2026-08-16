unit UConsRelAdvogN;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, ExtCtrls, StdCtrls, Buttons, DB,
  IBCustomDataSet, IBQuery, URelAdvogN;

type
  TFrmConsRelAdvogN = class(TForm)
    GroupBox1: TGroupBox;
    Edit1: TEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    Panel1: TPanel;
    DBGrid1: TDBGrid;
    IBQuery1: TIBQuery;
    DataSource1: TDataSource;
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
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmConsRelAdvogN: TFrmConsRelAdvogN;

implementation

uses UDm1;

{$R *.dfm}

procedure TFrmConsRelAdvogN.BitBtn3Click(Sender: TObject);
begin
Close;
end;

procedure TFrmConsRelAdvogN.BitBtn1Click(Sender: TObject);
begin
If edit1.Text = '' then begin
MessageDlg('Digite um Nome !',MtError,[MbOk],0);
Abort;
end
else
IBQuery1.Close;
IBQuery1.SQL.Clear;
IBQuery1.SQL.Add('Select * from Advogado where Upper (nome_Adv) like Upper (:N)');
IBQuery1.Params[0].AsString := Edit1.Text + '%';
IBQuery1.Open;
end;

procedure TFrmConsRelAdvogN.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
IBQuery1.Close;
Dm1.Transaction.Active := False;
end;

procedure TFrmConsRelAdvogN.BitBtn2Click(Sender: TObject);
begin
FrmRelAdvogN.QuickRep1.Preview;
end;

end.
