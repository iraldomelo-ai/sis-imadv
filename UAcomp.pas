unit UAcomp;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, Buttons, DB, Mask, DBCtrls, Grids, DBGrids,
  IBCustomDataSet;

type
  TFrmAcomp = class(TForm)
    GroupBox1: TGroupBox;
    Panel1: TPanel;
    BtNovo: TSpeedButton;
    BtEditar: TSpeedButton;
    BtSalvar: TSpeedButton;
    BtCancelar: TSpeedButton;
    BtExcluir: TSpeedButton;
    BtSair: TSpeedButton;
    Panel2: TPanel;
    Label1: TLabel;
    Codigo: TDBEdit;
    DataSource1: TDataSource;
    Label2: TLabel;
    NProcesso: TDBEdit;
    Label3: TLabel;
    LocalTran: TDBEdit;
    Label4: TLabel;
    Pasta: TDBEdit;
    Label5: TLabel;
    Data: TDBEdit;
    Label6: TLabel;
    Cliente: TDBEdit;
    Label7: TLabel;
    Advogado: TDBEdit;
    BtLancar: TSpeedButton;
    Label8: TLabel;
    DataAcomp: TDBEdit;
    Label9: TLabel;
    Horario: TDBEdit;
    Label10: TLabel;
    Descricao: TDBEdit;
    DBGrid1: TDBGrid;
    DSetPesq: TIBDataSet;
    DSourcePesq: TDataSource;
    Panel3: TPanel;
    Panel4: TPanel;
    Edit1: TEdit;
    Label11: TLabel;
    DBGrid2: TDBGrid;
    BtOk: TSpeedButton;
    DSetPesqNUMERO_PROC: TIBStringField;
    DSetPesqCLIENTE_PROC: TIBStringField;
    DSetPesqDATACAD_PROC: TDateField;
    DSetPesqJUIZO_PROC: TIBStringField;
    DSetPesqADVOGADO_PROC: TIBStringField;
    DSetPesqPASTA_PROC: TIBStringField;
    procedure BtSairClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BtNovoClick(Sender: TObject);
    procedure BtEditarClick(Sender: TObject);
    procedure BtSalvarClick(Sender: TObject);
    procedure BtCancelarClick(Sender: TObject);
    procedure BtExcluirClick(Sender: TObject);
    procedure BtOkClick(Sender: TObject);
    procedure BtLancarClick(Sender: TObject);
    procedure DBGrid2DblClick(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmAcomp: TFrmAcomp;

implementation

uses UDm1;

{$R *.dfm}

procedure TFrmAcomp.BtSairClick(Sender: TObject);
begin
Close;
end;

procedure TFrmAcomp.FormActivate(Sender: TObject);
begin
Dm1.Transaction.StartTransaction;
Dm1.DSetAcomp.Open;
DsetPesq.Open;
end;

procedure TFrmAcomp.FormClose(Sender: TObject; var Action: TCloseAction);
begin
Dm1.DSetAcomp.Close;
DsetPesq.Close;
Dm1.Transaction.Commit;
end;

procedure TFrmAcomp.BtNovoClick(Sender: TObject);
Var N : Integer;
begin
Dm1.DSetAcomp.First;
If Dm1.DSetAcomp.FieldCount = 0 Then
N := 1
Else
Begin
Dm1.DSetAcomp.Last;
N := Dm1.DSetAcompCODAC.AsInteger + 1;
end;
BtNovo.Enabled := False;
BtEditar.Enabled := False;
BtSalvar.Enabled := True;
BtCancelar.Enabled := True;
BtExcluir.Enabled := False;
BtSair.Enabled := False;
GroupBox1.Enabled := True;
DbGrid1.Enabled := False;
NProcesso.Enabled := True;
BtLancar.Enabled := True;
Dm1.DSetAcomp.Insert;
Dm1.DSetAcompCODAC.AsInteger := N;
NProcesso.SetFocus;
End;


procedure TFrmAcomp.BtEditarClick(Sender: TObject);
begin
BtNovo.Enabled := False;
BtEditar.Enabled := False;
BtSalvar.Enabled := True;
BtCancelar.Enabled := True;
BtExcluir.Enabled := False;
BtSair.Enabled := False;
GroupBox1.Enabled := True;
DBgrid1.Enabled := False;
DataAcomp.SetFocus;
Dm1.DSetAcomp.Edit;
end;

procedure TFrmAcomp.BtSalvarClick(Sender: TObject);
begin
BtNovo.Enabled := True;
BtEditar.Enabled := True;
BtSalvar.Enabled := False;
BtCancelar.Enabled := False;
BtExcluir.Enabled := True;
BtSair.Enabled := True;
GroupBox1.Enabled := False;
DBgrid1.Enabled := True;
Dm1.DSetAcomp.Post;

end;

procedure TFrmAcomp.BtCancelarClick(Sender: TObject);
begin
BtNovo.Enabled := True;
BtEditar.Enabled := True;
BtSalvar.Enabled := False;
BtCancelar.Enabled := True;
BtExcluir.Enabled := True;
BtSair.Enabled := True;
BtLancar.Enabled := False;
GroupBox1.Enabled := False;
DbGrid1.Enabled := True;
Dm1.DSetAcomp.Cancel;
end;

procedure TFrmAcomp.BtExcluirClick(Sender: TObject);
begin
If MessageDlg('Atenção !!! Confirma Exclusão do Registro ?',MtConfirmation,[MbYes,MBNo],0) = MrYes Then
Begin
Dm1.DSetAcomp.Delete;
BtNovo.Enabled := True;
BtEditar.Enabled := True;
BtSalvar.Enabled := False;
BtCancelar.Enabled := False;
BtExcluir.Enabled := True;
BtSair.Enabled := True;
GroupBox1.Enabled := False;
DbGrid1.Enabled := True;
end;
If Dm1.DSetAcomp.RecordCount = 0 Then
Begin
BtExcluir.Enabled := False;
end;
 end;

procedure TFrmAcomp.BtOkClick(Sender: TObject);
begin
Panel3.Visible := False;
BtLancar.Enabled := False;
BtNovo.Enabled := True;
BtEditar.Enabled := True;
BtSalvar.Enabled := False;
BtCancelar.Enabled := True;
BtExcluir.Enabled := True;
BtSair.Enabled := True;
GroupBox1.Enabled := False;
DbGrid1.Enabled := True;
Dm1.DSetAcomp.Cancel;
end;

procedure TFrmAcomp.BtLancarClick(Sender: TObject);
begin
Panel3.Visible := True;
end;

procedure TFrmAcomp.DBGrid2DblClick(Sender: TObject);
begin
FrmAcomp.NProcesso.Text := DSetPesqNUMERO_PROC.AsString;
FrmAcomp.Cliente.Text   := DSetPesqCLIENTE_PROC.AsString;
FrmAcomp.Data.Text      := DSetPesqDATACAD_PROC.AsString;
FrmAcomp.LocalTran.Text := DSetPesqJUIZO_PROC.AsString;
FrmAcomp.Advogado.Text  := DSetPesqADVOGADO_PROC.AsString;
FrmAcomp.Pasta.Text     := DSetPesqPASTA_PROC.AsString;
BtLancar.Enabled := False;
Nprocesso.Enabled := False;
Panel3.Visible := false;
end;

procedure TFrmAcomp.Edit1Change(Sender: TObject);
begin
DsetPesq.Locate('Numero_Proc',Edit1.Text,[LocaseInsensitive,LopartialKey]);
//DataSetPesq.Locate('NUMERO_PROC',Edit1.Text,[LocaseInsensitive,lopartialkey]);
end;

end.
