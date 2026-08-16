unit UConsRelCli;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Grids, DBGrids, ExtCtrls, DB,
  IBCustomDataSet, IBQuery, URelClienteC, DBTables;

type
  TFrmConsRelCli = class(TForm)
    GroupBox1: TGroupBox;
    Edit1: TEdit;
    BtConsultar: TBitBtn;
    BtSair: TBitBtn;
    Panel1: TPanel;
    Image1: TImage;
    DBGrid1: TDBGrid;
    BitBtn1: TBitBtn;
    DataSource1: TDataSource;
    IBQuery1: TIBQuery;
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
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure BtConsultarClick(Sender: TObject);
    procedure BtSairClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmConsRelCli: TFrmConsRelCli;

implementation

uses UDm1;


{$R *.dfm}

procedure TFrmConsRelCli.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
if not(Key in['0'..'9',#8,#13,#9]) then
Key:= #0;
end;

procedure TFrmConsRelCli.BtConsultarClick(Sender: TObject);
begin
if edit1.Text = '' then
begin
messagedlg('Digite um Código !',MtError,[MbOk],0);
Abort;
end
Else
IBQuery1.Close;
IBQuery1.SQL.Clear;
IBQuery1.SQL.Add('Select * From Cliente where Cod_Cli= :Cod');
IBQuery1.Params[0].AsInteger := StrToInt (Edit1.Text);
IBQuery1.Open;
end;

procedure TFrmConsRelCli.BtSairClick(Sender: TObject);
begin
Close;
end;

procedure TFrmConsRelCli.BitBtn1Click(Sender: TObject);
begin
FrmRelClienteC.QrRelClienteC.Preview;

end;

procedure TFrmConsRelCli.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
IBQuery1.Close;
Dm1.Transaction.Active := False;
end;

end.
