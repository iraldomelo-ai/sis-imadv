unit UPContrat;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Buttons, ExtCtrls, StdCtrls, DBCtrls, DB, Mask;

type
  TFrmPContrat = class(TForm)
    Panel1: TPanel;
    BtNovo: TSpeedButton;
    BtEditar: TSpeedButton;
    BtSalvar: TSpeedButton;
    BtCancelar: TSpeedButton;
    BtExcluir: TSpeedButton;
    BtAnterior: TSpeedButton;
    BtProximo: TSpeedButton;
    BTSair: TSpeedButton;
    Label1: TLabel;
    Codigo: TDBEdit;
    DataSource1: TDataSource;
    Label2: TLabel;
    Label4: TLabel;
    InscEst: TDBEdit;
    Label5: TLabel;
    Nome: TDBEdit;
    Label6: TLabel;
    endereco: TDBEdit;
    Label7: TLabel;
    Bairro: TDBEdit;
    Label8: TLabel;
    CEP: TDBEdit;
    Label9: TLabel;
    RG: TDBEdit;
    Label10: TLabel;
    CPF: TDBEdit;
    Label11: TLabel;
    Fax: TDBEdit;
    Label12: TLabel;
    Telefone: TDBEdit;
    Label13: TLabel;
    DataNasc: TDBEdit;
    Label14: TLabel;
    Cidade: TDBEdit;
    Label15: TLabel;
    UF: TDBEdit;
    Label16: TLabel;
    OBS: TDBMemo;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    Cnpj: TDBEdit;
    DBComboBox1: TDBComboBox;
    procedure BTSairClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BtNovoClick(Sender: TObject);
    procedure BtEditarClick(Sender: TObject);
    procedure BtSalvarClick(Sender: TObject);
    procedure BtCancelarClick(Sender: TObject);
    procedure BtExcluirClick(Sender: TObject);
    procedure BtAnteriorClick(Sender: TObject);
    procedure BtProximoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmPContrat: TFrmPContrat;

implementation

uses UDm1;

{$R *.dfm}

procedure TFrmPContrat.BTSairClick(Sender: TObject);
begin
Close;
end;

procedure TFrmPContrat.FormActivate(Sender: TObject);
begin
Dm1.Transaction.StartTransaction;
Dm1.DSetPContrat.Open
end;

procedure TFrmPContrat.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
Dm1.DSetPContrat.Close;
Dm1.Transaction.Commit;
end;

procedure TFrmPContrat.BtNovoClick(Sender: TObject);
Var N : Integer;
begin
Dm1.DSetPContrat.First;
If Dm1.DSetPContrat.FieldCount = 0 Then
N := 1
Else
Begin
Dm1.DSetPContrat.Last;
N := Dm1.DSetPContratCOD_CONTRA.AsInteger + 1;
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
Dm1.DSetPContrat.Insert;
Dm1.DSetPContratCOD_CONTRA.AsInteger := N;
DBComboBox1.SetFocus;
End;


procedure TFrmPContrat.BtEditarClick(Sender: TObject);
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
DBComboBox1.SetFocus;
Dm1.DSetPContrat.Edit;

end;

procedure TFrmPContrat.BtSalvarClick(Sender: TObject);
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
Dm1.DSetPContrat.Post;

end;

procedure TFrmPContrat.BtCancelarClick(Sender: TObject);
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
Dm1.DSetPContrat.Cancel;

end;

procedure TFrmPContrat.BtExcluirClick(Sender: TObject);
begin
If MessageDlg('Atenção !!! Confirma Exclusão do Registro ?',MtConfirmation,[MbYes,MBNo],0) = MrYes Then
Begin
Dm1.DSetPContrat.Delete;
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
If Dm1.DSetPContrat.RecordCount = 0 Then
Begin
BtExcluir.Enabled := False;
end;
 end;

procedure TFrmPContrat.BtAnteriorClick(Sender: TObject);
begin
Dm1.DSetPContrat.Prior;
end;

procedure TFrmPContrat.BtProximoClick(Sender: TObject);
begin
Dm1.DSetPContrat.Next;
end;

end.
