unit UConsApagar;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, IBCustomDataSet, IBQuery, Buttons, Grids, DBGrids;

type
  TFrmConsApagar = class(TForm)
    DBGrid1: TDBGrid;
    BtPago: TSpeedButton;
    BtEmAberto: TSpeedButton;
    BtTodas: TSpeedButton;
    BtSair: TSpeedButton;
    IBQuery1: TIBQuery;
    IBQuery2: TIBQuery;
    DSource: TDataSource;
    IBQuery1CODAPAGAR: TIntegerField;
    IBQuery1DATEMISSAO: TDateField;
    IBQuery1DATVENC: TDateField;
    IBQuery1TIPO: TIBStringField;
    IBQuery1NUMERO: TIBStringField;
    IBQuery1CLIENTE: TIBStringField;
    IBQuery1VALOR: TFloatField;
    IBQuery1DATALIQUIDA: TDateField;
    IBQuery1VALORPAGO: TFloatField;
    IBQuery1SITUACAO: TIBStringField;
    IBQuery1HISTORICO: TIBStringField;
    IBQuery2VALORPAGO: TFloatField;
    procedure BtPagoClick(Sender: TObject);
    procedure BtEmAbertoClick(Sender: TObject);
    procedure BtTodasClick(Sender: TObject);
    procedure BtSairClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmConsApagar: TFrmConsApagar;

implementation

uses UDm1;

{$R *.dfm}

procedure TFrmConsApagar.BtPagoClick(Sender: TObject);
begin
IBQuery1.Close;
IBQuery1.SQL.Clear;
IBQuery1.SQL.Add('Select * From CONTAPAGAR Where Situacao ='+quotedstr('Pago !'));
IBQuery1.Open;
end;

procedure TFrmConsApagar.BtEmAbertoClick(Sender: TObject);
begin
IBQuery1.Close;
IBQuery1.SQL.Clear;
IBQuery1.SQL.Add('Select * From CONTAPAGAR Where Situacao =' +quotedstr('Em Aberto !'));
IBQuery1.Open;
end;

procedure TFrmConsApagar.BtTodasClick(Sender: TObject);
begin
IBQuery1.Close;
IBQuery1.SQL.Clear;
IBQuery1.SQL.Add('Select * From CONTAPAGAR ');
IBQuery1.Open;
end;

procedure TFrmConsApagar.BtSairClick(Sender: TObject);
begin
IBQuery1.Close;
IBQuery1.SQL.Clear;
Dm1.Transaction.Active := False;
Close;
end;

end.
