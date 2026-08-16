unit UCliente;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Buttons, ExtCtrls, DB, StdCtrls, Mask, DBCtrls;

type
  TFrmCliente = class(TForm)
    Panel1: TPanel;
    BtNovo: TSpeedButton;
    BtEditar: TSpeedButton;
    BtSalvar: TSpeedButton;
    BtCancelar: TSpeedButton;
    BtExcluir: TSpeedButton;
    BtAnterior: TSpeedButton;
    BtProximo: TSpeedButton;
    BtSair: TSpeedButton;
    DataSource1: TDataSource;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Codigo: TDBEdit;
    Nome: TDBEdit;
    Cadastro: TDBEdit;
    Conhecido: TDBEdit;
    Email: TDBEdit;
    Nacionalidade: TDBEdit;
    Profissao: TDBEdit;
    Datanasc: TDBEdit;
    GroupBox2: TGroupBox;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    FoneComercial: TDBEdit;
    Ramal: TDBEdit;
    Fax: TDBEdit;
    FonePart: TDBEdit;
    Celular: TDBEdit;
    GroupBox6: TGroupBox;
    Obs: TDBMemo;
    GroupBox3: TGroupBox;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    RG: TDBEdit;
    CPF: TDBEdit;
    CTPS: TDBEdit;
    Serie: TDBEdit;
    Pis: TDBEdit;
    GroupBox4: TGroupBox;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Rua: TDBEdit;
    Numero: TDBEdit;
    Cidade: TDBEdit;
    UF: TDBEdit;
    Cep: TDBEdit;
    Bairro: TDBEdit;
    GroupBox5: TGroupBox;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Razao: TDBEdit;
    NomeFantasia: TDBEdit;
    InscEst: TDBEdit;
    DBComboBox1: TDBComboBox;
    DBComboBox2: TDBComboBox;
    complemento: TDBEdit;
    cnpj: TDBEdit;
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
  FrmCliente: TFrmCliente;

implementation

uses UDm1;

{$R *.dfm}

procedure TFrmCliente.BtSairClick(Sender: TObject);
begin
Close;
end;

procedure TFrmCliente.FormActivate(Sender: TObject);
begin
Dm1.Transaction.StartTransaction;
Dm1.DSetClient.Open;
end;

procedure TFrmCliente.FormClose(Sender: TObject; var Action: TCloseAction);
begin
Dm1.DSetClient.Close;
Dm1.Transaction.Commit;
end;

procedure TFrmCliente.BtNovoClick(Sender: TObject);
Var N : Integer;
begin
Dm1.DSetClient.First;
If Dm1.DSetClient.FieldCount = 0 Then
N := 1
Else
Begin
Dm1.DSetClient.Last;
N := Dm1.DSetClientCOD_CLI.AsInteger + 1;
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
GroupBox4.Enabled := True;
GroupBox5.Enabled := True;
GroupBox6.Enabled := True;
Dm1.DSetClient.Insert;
Dm1.DSetClientCOD_CLI.AsInteger := N;
Dm1.DSetClientDATACAD_CLI.Value := Date;
Nome.SetFocus;
End;
procedure TFrmCliente.BtCancelarClick(Sender: TObject);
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
GroupBox4.Enabled := False;
GroupBox5.Enabled := False;
GroupBox6.Enabled := False;
Dm1.DSetClient.Cancel;
end;

procedure TFrmCliente.BtEditarClick(Sender: TObject);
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
GroupBox2.Enabled := True;
GroupBox3.Enabled := True;
GroupBox4.Enabled := True;
GroupBox5.Enabled := True;
GroupBox6.Enabled := True;
Nome.SetFocus;
Dm1.DSetClient.Edit;
end;

procedure TFrmCliente.BtSalvarClick(Sender: TObject);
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
GroupBox4.Enabled := False;
GroupBox5.Enabled := False;
GroupBox6.Enabled := False;
Dm1.DSetClient.Post;

end;

procedure TFrmCliente.BtExcluirClick(Sender: TObject);
begin
If MessageDlg('Atenção !!! Confirma Exclusão do Registro ?',MtConfirmation,[MbYes,MBNo],0) = MrYes Then
Begin
Dm1.DSetClient.Delete;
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
GroupBox4.Enabled := False;
GroupBox5.Enabled := False;
GroupBox6.Enabled := False;
end;
If Dm1.DSetClient.RecordCount = 0 Then
Begin
BtExcluir.Enabled := False;
end;
 end;
  procedure TFrmCliente.BtAnteriorClick(Sender: TObject);
begin
Dm1.DSetClient.Prior;
end;

procedure TFrmCliente.BtProximoClick(Sender: TObject);
begin
Dm1.DSetClient.Next;
end;

end.
