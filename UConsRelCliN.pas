unit UConsRelCliN;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, ExtCtrls, StdCtrls, Buttons, DB,
  IBCustomDataSet, IBQuery, URelClienteN;

type
  TFrmConsRelCliN = class(TForm)
    GroupBox1: TGroupBox;
    Panel1: TPanel;
    Edit1: TEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    Image1: TImage;
    IBQuery1: TIBQuery;
    DataSource1: TDataSource;
    IBQuery1COD_CLI: TIntegerField;
    IBQuery1NOME_CLI: TIBStringField;
    IBQuery1DATACAD_CLI: TDateField;
    IBQuery1CONHEPOR_CLI: TIBStringField;
    IBQuery1EMAIL_CLI: TIBStringField;
    IBQuery1NASCIONAL_CLI: TIBStringField;
    IBQuery1SEXO_CLI: TIBStringField;
    IBQuery1ESTCIVIL_CLI: TIBStringField;
    IBQuery1PROF_CLI: TIBStringField;
    IBQuery1DATNASC_CLI: TDateField;
    IBQuery1TELEFCOMERC_CLI: TIBStringField;
    IBQuery1RAMALCOMERC_CLI: TIBStringField;
    IBQuery1FAXCOMERC_CLI: TIBStringField;
    IBQuery1TELEF_CLI: TIBStringField;
    IBQuery1CELU_CLI: TIBStringField;
    IBQuery1RG_CLI: TIBStringField;
    IBQuery1CPF_CLI: TIBStringField;
    IBQuery1CTPS_CLI: TIBStringField;
    IBQuery1SERIE_CLI: TIBStringField;
    IBQuery1PIS_CLI: TIBStringField;
    IBQuery1END_CLI: TIBStringField;
    IBQuery1NUMERO_CLI: TIBStringField;
    IBQuery1CIDADE_CLI: TIBStringField;
    IBQuery1UF_CLI: TIBStringField;
    IBQuery1CEP_CLI: TIBStringField;
    IBQuery1BAIRRO_CLI: TIBStringField;
    IBQuery1RAZSOC_CLI: TIBStringField;
    IBQuery1NOMEFANT_CLI: TIBStringField;
    IBQuery1INSCEST_CLI: TIBStringField;
    IBQuery1OBS_CLI: TMemoField;
    IBQuery1CNPJ_CLI: TIBStringField;
    IBQuery1COMPLE_CLI: TIBStringField;
    DBGrid1: TDBGrid;
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmConsRelCliN: TFrmConsRelCliN;

implementation

uses UDm1;

{$R *.dfm}

procedure TFrmConsRelCliN.BitBtn3Click(Sender: TObject);
begin
Close;
end;

procedure TFrmConsRelCliN.BitBtn1Click(Sender: TObject);
begin
if edit1.Text = '' then begin
messagedlg ('Digite um Nome!',mterror,[mbok],0);
abort;
end
else
IBQuery1.Close;
IBQuery1.SQL.Clear ;
IBQuery1.SQL.Add ('Select * from Cliente where Upper (nome_cli) like Upper (:N)');
IBQuery1.Params[0].AsString  := edit1.Text + '%';
IBQuery1.Open;    
end;

procedure TFrmConsRelCliN.BitBtn2Click(Sender: TObject);
begin
FrmRelClienteN.QuickRep1.Preview;
end;

procedure TFrmConsRelCliN.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
IBQuery1.Close;
Dm1.Transaction.Active := False;
end;

end.
