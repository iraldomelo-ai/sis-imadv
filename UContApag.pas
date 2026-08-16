unit UContApag;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Buttons, DB, Mask, DBCtrls;

type
  TFrmContApag = class(TForm)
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
    titulo: TDBEdit;
    DataSource1: TDataSource;
    Label2: TLabel;
    DataEmissao: TDBEdit;
    Label3: TLabel;
    Datavenc: TDBEdit;
    Label4: TLabel;
    Label5: TLabel;
    Numero: TDBEdit;
    Label6: TLabel;
    Fornecedor: TDBEdit;
    Label7: TLabel;
    Valor: TDBEdit;
    Label12: TLabel;
    Historico: TDBEdit;
    Panel2: TPanel;
    Label11: TLabel;
    DBText1: TDBText;
    DBComboBox1: TDBComboBox;
    procedure BtNovoClick(Sender: TObject);
    procedure BtEditarClick(Sender: TObject);
    procedure BtSalvarClick(Sender: TObject);
    procedure BtCancelarClick(Sender: TObject);
    procedure BtExcluirClick(Sender: TObject);
    procedure BtAnteriorClick(Sender: TObject);
    procedure BtProximoClick(Sender: TObject);
    procedure BtSairClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmContApag: TFrmContApag;

implementation

uses UDm1;

{$R *.dfm}

procedure TFrmContApag.BtNovoClick(Sender: TObject);
Var N : Integer;
begin
Dm1.DSetContApag.First;
If Dm1.DSetContApag.FieldCount = 0 Then
N := 1
Else
Begin
Dm1.DSetContApag.Last;
N := Dm1.DSetContApagCODAPAGAR.AsInteger + 1;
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
Dm1.DSetContApag.Insert;
Dm1.DSetContApagCODAPAGAR.AsInteger := N;
Dm1.DSetContApagDATEMISSAO.Value := Date;
DBComboBox1.SetFocus;
End;

procedure TFrmContApag.BtEditarClick(Sender: TObject);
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
Dm1.DSetContApag.Edit;
end;

procedure TFrmContApag.BtSalvarClick(Sender: TObject);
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
Dm1.DSetContApag.Post;

end;

procedure TFrmContApag.BtCancelarClick(Sender: TObject);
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
Dm1.DSetContApag.Cancel;
end;

procedure TFrmContApag.BtExcluirClick(Sender: TObject);
begin
If MessageDlg('Atenção !!! Confirma Exclusão do registro ?',MtConfirmation,[MbYes,MBNo],0)= MrYes Then
Begin
Dm1.DSetContApag.Delete;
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
If Dm1.DSetContApag.RecordCount = 0 Then
Begin
BtExcluir.Enabled := False;
end;
 end;


procedure TFrmContApag.BtAnteriorClick(Sender: TObject);
begin
Dm1.DSetContApag.Prior;
end;

procedure TFrmContApag.BtProximoClick(Sender: TObject);
begin
Dm1.DSetContApag.Next;
end;

procedure TFrmContApag.BtSairClick(Sender: TObject);
begin
Close;
end;

procedure TFrmContApag.FormActivate(Sender: TObject);
begin
Dm1.Transaction.StartTransaction;
Dm1.DSetContApag.Open;
end;

procedure TFrmContApag.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
Dm1.DSetContApag.Close;
Dm1.Transaction.Commit;
end;

end.
