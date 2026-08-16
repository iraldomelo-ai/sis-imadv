unit UCadAdvog;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, StdCtrls, Mask, DBCtrls, Buttons, ExtCtrls, IBCustomDataSet;

type
  TFrmAdvogados = class(TForm)
    GroupBox1: TGroupBox;
    Panel1: TPanel;
    BtNovo: TSpeedButton;
    BtEditar: TSpeedButton;
    BtSalvar: TSpeedButton;
    BtCancelar: TSpeedButton;
    BtExcluir: TSpeedButton;
    BtAnterior: TSpeedButton;
    BtProximo: TSpeedButton;
    BtSair: TSpeedButton;
    Label1: TLabel;
    Codigo: TDBEdit;
    Label2: TLabel;
    Nome: TDBEdit;
    Label3: TLabel;
    Email: TDBEdit;
    Label4: TLabel;
    DataNasc: TDBEdit;
    Label5: TLabel;
    HomePage: TDBEdit;
    GroupBox2: TGroupBox;
    Label6: TLabel;
    Rua: TDBEdit;
    Label7: TLabel;
    Numero: TDBEdit;
    Label8: TLabel;
    Label9: TLabel;
    Bairro: TDBEdit;
    Label10: TLabel;
    Cidade: TDBEdit;
    Label11: TLabel;
    UF: TDBEdit;
    Label12: TLabel;
    CEP: TDBEdit;
    GroupBox3: TGroupBox;
    Label13: TLabel;
    Telefone: TDBEdit;
    Label14: TLabel;
    Celular: TDBEdit;
    Label15: TLabel;
    NOab: TDBEdit;
    Label16: TLabel;
    ValorHono: TDBEdit;
    Label17: TLabel;
    Salario: TDBEdit;
    Label18: TLabel;
    DataAdmissao: TDBEdit;
    Label19: TLabel;
    DataDemissao: TDBEdit;
    Label20: TLabel;
    Label21: TLabel;
    RG: TDBEdit;
    Label22: TLabel;
    Cpf: TDBEdit;
    Label23: TLabel;
    Ctps: TDBEdit;
    Label24: TLabel;
    Serie: TDBEdit;
    Label25: TLabel;
    Obs: TDBMemo;
    DSetEspecAdv: TIBDataSet;
    DSourceEspecAdv: TDataSource;
    DBLookupComboBox1: TDBLookupComboBox;
    complemento: TDBEdit;
    DataSource1: TDataSource;
    procedure BtSairClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BtNovoClick(Sender: TObject);
    procedure BtCancelarClick(Sender: TObject);
    procedure BtEditarClick(Sender: TObject);
    procedure BtSalvarClick(Sender: TObject);
    procedure BtExcluirClick(Sender: TObject);
    procedure BtAnteriorClick(Sender: TObject);
    procedure BtProximoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmAdvogados: TFrmAdvogados;

implementation

uses UDm1;

{$R *.dfm}

procedure TFrmAdvogados.BtSairClick(Sender: TObject);
begin
Close;
end;

procedure TFrmAdvogados.FormActivate(Sender: TObject);
begin
Dm1.Transaction.StartTransaction;
Dm1.DSetCadAdvog.Open;
DsetEspecAdv.Open;
end;

procedure TFrmAdvogados.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
Dm1.DSetCadAdvog.Close;
DsetEspecAdv.Close;
Dm1.Transaction.Commit;
end;

procedure TFrmAdvogados.BtNovoClick(Sender: TObject);
Var N : Integer;
begin
Dm1.DSetCadAdvog.First;
If Dm1.DSetCadAdvog.FieldCount = 0 Then
N := 1
Else
Begin
Dm1.DSetCadAdvog.Last;
N := Dm1.DSetCadAdvogCOD_ADV.AsInteger + 1;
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
GroupBox2.Enabled := True;
GroupBox3.Enabled := True;
Dm1.DSetCadAdvog.Insert;
Dm1.DSetCadAdvogCOD_ADV.AsInteger := N;
Nome.SetFocus;
End;

procedure TFrmAdvogados.BtCancelarClick(Sender: TObject);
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
GroupBox2.Enabled := False;
GroupBox3.Enabled := False;
Dm1.DSetCadAdvog.Cancel;

end;

procedure TFrmAdvogados.BtEditarClick(Sender: TObject);
begin
Dm1.DSetCadAdvog.Edit;
BtNovo.Enabled := False;
BtEditar.Enabled := False;
BtSalvar.Enabled := True;
BtCancelar.Enabled := True;
BtExcluir.Enabled := False;
BtAnterior.Enabled := False;
BtProximo.Enabled := False;
BtSair.Enabled := False;
GroupBox1.Enabled := True;
GroupBox2.Enabled := True;
GroupBox3.Enabled := True;
Nome.SetFocus;
end;

procedure TFrmAdvogados.BtSalvarClick(Sender: TObject);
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
GroupBox2.Enabled := False;
GroupBox3.Enabled := False;
Dm1.DSetCadAdvog.Post;
end;

procedure TFrmAdvogados.BtExcluirClick(Sender: TObject);
begin
If MessageDlg('Atenção !!! Confirma Exclusão do Registro ?',MtConfirmation,[MbYes,MBNo],0) = MrYes Then
Begin
Dm1.DSetCadAdvog.Delete;
BtNovo.Enabled := True;
BtEditar.Enabled := True;
BtSalvar.Enabled := False;
BtCancelar.Enabled := False;
BtExcluir.Enabled := True;
BtAnterior.Enabled := True;
BtProximo.Enabled := True;
BtSair.Enabled := True;
GroupBox1.Enabled := False;
GroupBox2.Enabled := False;
GroupBox3.Enabled := False;
end;
If Dm1.DSetCadAdvog.RecordCount = 0 Then
Begin
BtExcluir.Enabled := False;
end;
 end;

procedure TFrmAdvogados.BtAnteriorClick(Sender: TObject);
begin
Dm1.DSetCadAdvog.Prior;
end;

procedure TFrmAdvogados.BtProximoClick(Sender: TObject);
begin
Dm1.DSetCadAdvog.Next;
end;

end.
