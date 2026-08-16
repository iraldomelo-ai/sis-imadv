unit UAdvogContrat;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Buttons, ExtCtrls, StdCtrls, DB, Mask, DBCtrls, IBCustomDataSet;

type
  TFrmAdvogContrat = class(TForm)
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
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
    DataSource1: TDataSource;
    Label2: TLabel;
    Nome: TDBEdit;
    Label3: TLabel;
    Email: TDBEdit;
    Label4: TLabel;
    DataNasc: TDBEdit;
    Label5: TLabel;
    HomePage: TDBEdit;
    Label6: TLabel;
    Rua: TDBEdit;
    Label7: TLabel;
    Numero: TDBEdit;
    Label8: TLabel;
    complemento: TDBEdit;
    Label9: TLabel;
    Bairro: TDBEdit;
    Label10: TLabel;
    Cidade: TDBEdit;
    Label11: TLabel;
    UF: TDBEdit;
    Label12: TLabel;
    Cep: TDBEdit;
    Label13: TLabel;
    Telefone: TDBEdit;
    Label14: TLabel;
    Celular: TDBEdit;
    Label16: TLabel;
    DBEdit4: TDBEdit;
    Label17: TLabel;
    Honorario: TDBEdit;
    Label18: TLabel;
    Salario: TDBEdit;
    Label19: TLabel;
    DataAdmissao: TDBEdit;
    Label20: TLabel;
    DataDemissao: TDBEdit;
    Label21: TLabel;
    Label22: TLabel;
    RG: TDBEdit;
    Label23: TLabel;
    CPF: TDBEdit;
    Label24: TLabel;
    CTPS: TDBEdit;
    Label25: TLabel;
    Serie: TDBEdit;
    Label15: TLabel;
    Obs: TDBMemo;
    DSetEspecAdv: TIBDataSet;
    DSourceEspecAdv: TDataSource;
    DBLookupComboBox1: TDBLookupComboBox;
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BtSairClick(Sender: TObject);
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
  FrmAdvogContrat: TFrmAdvogContrat;

implementation

uses UDm1;

{$R *.dfm}

procedure TFrmAdvogContrat.FormActivate(Sender: TObject);
begin
Dm1.Transaction.StartTransaction;
Dm1.DSetCadAdvogCont.Open;
DsetEspecAdv.Open;
end;

procedure TFrmAdvogContrat.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
Dm1.DSetCadAdvogCont.Close;
DsetEspecAdv.Close;
Dm1.Transaction.Commit;
end;

procedure TFrmAdvogContrat.BtSairClick(Sender: TObject);
begin
Close;
end;

procedure TFrmAdvogContrat.BtNovoClick(Sender: TObject);
Var N : Integer;
begin
Dm1.DSetCadAdvogCont.First;
If Dm1.DSetCadAdvogCont.FieldCount = 0 Then
N := 1
Else
Begin
Dm1.DSetCadAdvogCont.Last;
N := Dm1.DSetCadAdvogContCODADVCONT.AsInteger + 1;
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
Dm1.DSetCadAdvogCont.Insert;
Dm1.DSetCadAdvogContCODADVCONT.AsInteger := N;
Nome.SetFocus;
End;

procedure TFrmAdvogContrat.BtEditarClick(Sender: TObject);
begin
Dm1.DSetCadAdvogCont.Edit;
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


procedure TFrmAdvogContrat.BtSalvarClick(Sender: TObject);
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
Dm1.DSetCadAdvogCont.Post;
end;

procedure TFrmAdvogContrat.BtCancelarClick(Sender: TObject);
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
Dm1.DSetCadAdvogCont.Cancel;
end;
procedure TFrmAdvogContrat.BtExcluirClick(Sender: TObject);
begin
If MessageDlg('Atenção !!! Confirma Exclusão do Registro ?',MtConfirmation,[MbYes,MBNo],0) = MrYes Then
Begin
Dm1.DSetCadAdvogCont.Delete;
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
If Dm1.DSetCadAdvogCont.RecordCount = 0 Then
Begin
BtExcluir.Enabled := False;
end;
 end;

procedure TFrmAdvogContrat.BtAnteriorClick(Sender: TObject);
begin
Dm1.DSetCadAdvogCont.Prior;
end;

procedure TFrmAdvogContrat.BtProximoClick(Sender: TObject);
begin
Dm1.DSetCadAdvogCont.Last;
end;

end.
