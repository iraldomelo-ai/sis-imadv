unit UCadAcoes;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Buttons, ExtCtrls, Grids, DBGrids, StdCtrls, DB, Mask, DBCtrls;

type
  TFrmCadAcoes = class(TForm)
    Panel1: TPanel;
    BtNovo: TSpeedButton;
    BtEditar: TSpeedButton;
    BtSalvar: TSpeedButton;
    BtSair: TSpeedButton;
    GroupBox1: TGroupBox;
    DBGrid1: TDBGrid;
    Label1: TLabel;
    Codigo: TDBEdit;
    DataSource1: TDataSource;
    Label2: TLabel;
    Descricao: TDBEdit;
    procedure BtNovoClick(Sender: TObject);
    procedure BtEditarClick(Sender: TObject);
    procedure BtSalvarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BtSairClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmCadAcoes: TFrmCadAcoes;

implementation

uses UDm1;

{$R *.dfm}

procedure TFrmCadAcoes.BtNovoClick(Sender: TObject);
Var N : Integer;
begin
Dm1.DSetAcoes.First;
If Dm1.DSetAcoes.FieldCount = 0 Then
N := 1
Else
Begin
Dm1.DSetAcoes.Last;
N := Dm1.DSetAcoesCOD_ACAO.AsInteger + 1;
end;
BtNovo.Enabled := False;
BtEditar.Enabled := False;
BtSalvar.Enabled := True;
BtSair.Enabled := False;
DBGrid1.Enabled := False;
GroupBox1.Enabled := True;
Dm1.DSetAcoes.Insert;
Dm1.DSetAcoesCOD_ACAO.AsInteger := N;
Descricao.SetFocus;
end;

procedure TFrmCadAcoes.BtEditarClick(Sender: TObject);
begin
BtNovo.Enabled := False;
BtEditar.Enabled := False;
BtSalvar.Enabled := True;
BtSair.Enabled := False;
DBGrid1.Enabled := False;
GroupBox1.Enabled := True;
Dm1.DSetAcoes.Edit;
Descricao.SetFocus;

end;

procedure TFrmCadAcoes.BtSalvarClick(Sender: TObject);
begin
BtNovo.Enabled := True;
BtEditar.Enabled := True;
BtSalvar.Enabled := False;
BtSair.Enabled := True;
DBGrid1.Enabled := True;
GroupBox1.Enabled := False;
Dm1.DSetAcoes.Post;

end;

procedure TFrmCadAcoes.FormActivate(Sender: TObject);
begin
Dm1.Transaction.StartTransaction;
Dm1.DSetAcoes.Open;
end;

procedure TFrmCadAcoes.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
Dm1.DSetAcoes.Close;
Dm1.Transaction.Commit;
end;

procedure TFrmCadAcoes.BtSairClick(Sender: TObject);
begin
Close;
end;

end.
