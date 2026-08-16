unit UConsAreceb;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Buttons, Grids, DBGrids, DB, IBCustomDataSet, IBQuery;

type
  TFrmConsAReceb = class(TForm)
    DBGrid1: TDBGrid;
    BtPago: TSpeedButton;
    BtAberto: TSpeedButton;
    Todas: TSpeedButton;
    BtSair: TSpeedButton;
    IBQuery1: TIBQuery;
    IBQuery2: TIBQuery;
    DSource: TDataSource;
    IBQuery1CODRECEB: TIntegerField;
    IBQuery1DATEMISSAO: TDateField;
    IBQuery1DATVENC: TDateField;
    IBQuery1TIPO: TIBStringField;
    IBQuery1NUMERO: TIBStringField;
    IBQuery1CLIENTE: TIBStringField;
    IBQuery1VALOR: TFloatField;
    IBQuery1DATALIQUIDA: TDateField;
    IBQuery1VALORPAGO: TFloatField;
    IBQuery1SITUACAO: TIBStringField;
    IBQuery1PARCELA: TIBStringField;
    IBQuery1HISTORICO: TIBStringField;
    IBQuery2SITUACAO: TIBStringField;
    procedure BtPagoClick(Sender: TObject);
    procedure BtAbertoClick(Sender: TObject);
    procedure TodasClick(Sender: TObject);
    procedure BtSairClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmConsAReceb: TFrmConsAReceb;

implementation

uses UDm1;

{$R *.dfm}

procedure TFrmConsAReceb.BtPagoClick(Sender: TObject);
begin
IBQuery1.Close;
IBQuery1.SQL.Clear;
IBQuery1.SQL.Add('Select * From CONTRECEB Where Situacao ='+quotedstr('Pago !'));
IBQuery1.Open;
end;

procedure TFrmConsAReceb.BtAbertoClick(Sender: TObject);
begin
IBQuery1.Close;
IBQuery1.SQL.Clear;
IBQuery1.SQL.Add('Select * From CONTRECEB Where Situacao =' +quotedstr('Em Aberto !'));
IBQuery1.Open;
end;

procedure TFrmConsAReceb.TodasClick(Sender: TObject);
begin
IBQuery1.Close;
IBQuery1.SQL.Clear;
IBQuery1.SQL.Add('Select * From CONTRECEB ');
IBQuery1.Open;
end;

procedure TFrmConsAReceb.BtSairClick(Sender: TObject);
begin
IBQuery1.Close;
IBQuery1.SQL.Clear;
Dm1.Transaction.Active := False;
Close;
end;

end.
