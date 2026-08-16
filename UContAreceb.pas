unit UContAreceb;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, Buttons, StdCtrls, DBCtrls, DB, Mask, IBCustomDataSet;

type
  TFrmContAreceb = class(TForm)
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    BtNovo: TSpeedButton;
    BtEditar: TSpeedButton;
    BtSalvar: TSpeedButton;
    BtCancelar: TSpeedButton;
    BtExcluir: TSpeedButton;
    BtAnterior: TSpeedButton;
    BtProximo: TSpeedButton;
    BtSair: TSpeedButton;
    Label1: TLabel;
    Titulo: TDBEdit;
    DataSource1: TDataSource;
    Label2: TLabel;
    DataEmissao: TDBEdit;
    Label3: TLabel;
    DataVenci: TDBEdit;
    Label4: TLabel;
    Label5: TLabel;
    Numero: TDBEdit;
    Label6: TLabel;
    Label7: TLabel;
    Valor: TDBEdit;
    Label9: TLabel;
    Historico: TDBEdit;
    Panel2: TPanel;
    Label8: TLabel;
    DBText1: TDBText;
    DBComboBox1: TDBComboBox;
    Label10: TLabel;
    Parcela: TDBEdit;
    DBLookupComboBox1: TDBLookupComboBox;
    DSourceCliente: TDataSource;
    DSetCliente: TIBDataSet;
    DSetClienteNOME_CLI: TIBStringField;
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BtNovoClick(Sender: TObject);
    procedure BtEditarClick(Sender: TObject);
    procedure BtSalvarClick(Sender: TObject);
    procedure BtCancelarClick(Sender: TObject);
    procedure BtExcluirClick(Sender: TObject);
    procedure BtAnteriorClick(Sender: TObject);
    procedure BtProximoClick(Sender: TObject);
    procedure BtSairClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmContAreceb: TFrmContAreceb;

implementation

uses UDm1;

{$R *.dfm}

procedure TFrmContAreceb.FormActivate(Sender: TObject);
begin
Dm1.Transaction.StartTransaction;
Dm1.DSetContAreceb.Open;
DsetCliente.Open;
end;

procedure TFrmContAreceb.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
Dm1.DSetContAreceb.Close;
DsetCliente.Close;
Dm1.Transaction.Commit;
end;

procedure TFrmContAreceb.BtNovoClick(Sender: TObject);
Var N : Integer;
begin
Dm1.DSetContAreceb.First;
if Dm1.DSetContAreceb.FieldCount = 0 Then
N := 1
Else
Begin
Dm1.DSetContAreceb.Last;
N := Dm1.DSetContArecebCODRECEB.AsInteger + 1;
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
Dm1.DSetContAreceb.Insert;
Dm1.DSetContArecebDATEMISSAO.Value := Date;
Dm1.DSetContArecebCODRECEB.AsInteger := N;
Dbcombobox1.SetFocus;
End;
procedure TFrmContAreceb.BtEditarClick(Sender: TObject);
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
DBcomboBox1.SetFocus;
Dm1.DSetContAreceb.Edit;
end;

procedure TFrmContAreceb.BtSalvarClick(Sender: TObject);
begin
Dm1.DSetContAreceb.Post;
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

procedure TFrmContAreceb.BtCancelarClick(Sender: TObject);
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
Dm1.DSetContAreceb.Cancel;
end;

procedure TFrmContAreceb.BtExcluirClick(Sender: TObject);
begin
if MessageDlg ('Atenção !!! Confirma Exclusão do registro ?',MtConfirmation,[MbYes,MbNo],0)= MrYes then
Begin
Dm1.DSetContAreceb.Delete;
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
if Dm1.DSetContAreceb.RecordCount = 0 then
begin
BtExcluir.Enabled := False;
End;
  end;
    procedure TFrmContAreceb.BtAnteriorClick(Sender: TObject);
begin
Dm1.DSetContAreceb.Prior;
end;

procedure TFrmContAreceb.BtProximoClick(Sender: TObject);
begin
Dm1.DSetContAreceb.Next;
end;

procedure TFrmContAreceb.BtSairClick(Sender: TObject);
begin
Close;
end;

end.
