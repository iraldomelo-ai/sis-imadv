unit UConsCli;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, Buttons, StdCtrls, Grids, DBGrids, DB,
  IBCustomDataSet, IBQuery;

type
  TFrmConsCli = class(TForm)
    DataSource1: TDataSource;
    IBQuery1: TIBQuery;
    DBGrid1: TDBGrid;
    Edit1: TEdit;
    Label1: TLabel;
    BtSair: TSpeedButton;
    Image1: TImage;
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
    IBQuery1COMPLE_CLI: TIBStringField;
    IBQuery1RAZSOC_CLI: TIBStringField;
    IBQuery1NOMEFANT_CLI: TIBStringField;
    IBQuery1CNPJ_CLI: TIBStringField;
    IBQuery1INSCEST_CLI: TIBStringField;
    IBQuery1OBS_CLI: TMemoField;
    procedure BtSairClick(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmConsCli: TFrmConsCli;

implementation

uses UDm1;

{$R *.dfm}

procedure TFrmConsCli.BtSairClick(Sender: TObject);
begin
Close;
end;

procedure TFrmConsCli.Edit1Change(Sender: TObject);
begin
IBQuery1.Locate('NOME_CLI',Edit1.Text,[LoCaseInsensitive,Lopartialkey]);
end;

procedure TFrmConsCli.FormActivate(Sender: TObject);
begin
IBQuery1.Active := True;
end;

procedure TFrmConsCli.FormClose(Sender: TObject; var Action: TCloseAction);
begin
IBQuery1.Active := False;
Dm1.Transaction.Active := False;
end;

end.
