unit UCartorios;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, Buttons, StdCtrls, DB, Mask, DBCtrls, Grids, DBGrids;

type
  TFrmCartorios = class(TForm)
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    BtNovo: TSpeedButton;
    BtEditar: TSpeedButton;
    Btsalvar: TSpeedButton;
    BtSair: TSpeedButton;
    Label1: TLabel;
    Codigo: TDBEdit;
    DataSource1: TDataSource;
    Label2: TLabel;
    Descricao: TDBEdit;
    Label3: TLabel;
    Endereco: TDBEdit;
    Label4: TLabel;
    Fone: TDBEdit;
    Label5: TLabel;
    Contato: TDBEdit;
    DBGrid1: TDBGrid;
    procedure BtNovoClick(Sender: TObject);
    procedure BtEditarClick(Sender: TObject);
    procedure BtsalvarClick(Sender: TObject);
    procedure BtSairClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmCartorios: TFrmCartorios;

implementation

uses UDm1;

{$R *.dfm}

procedure TFrmCartorios.BtNovoClick(Sender: TObject);
Var N : Integer;
begin
Dm1.DSetCartorio.First;
If Dm1.DSetCartorio.FieldCount = 0 Then
N := 1
Else
Begin
Dm1.DSetCartorio.Last;
N := Dm1.DSetCartorioCOD_CART.AsInteger + 1;
end;
BtNovo.Enabled := False;
BtEditar.Enabled := False;
BtSalvar.Enabled := True;
BtSair.Enabled := False;
DBGrid1.Enabled := False;
GroupBox1.Enabled := True;
Dm1.DSetCartorio.Insert;
Dm1.DSetCartorioCOD_CART.AsInteger := N;
Descricao.SetFocus;
end;

procedure TFrmCartorios.BtEditarClick(Sender: TObject);
begin
BtNovo.Enabled := False;
BtEditar.Enabled := False;
BtSalvar.Enabled := True;
BtSair.Enabled := False;
DBGrid1.Enabled := False;
GroupBox1.Enabled := True;
Dm1.DSetCartorio.Edit;
Descricao.SetFocus;

end;

procedure TFrmCartorios.BtsalvarClick(Sender: TObject);
begin
BtNovo.Enabled := True;
BtEditar.Enabled := True;
BtSalvar.Enabled := False;
BtSair.Enabled := True;
DBGrid1.Enabled := True;
GroupBox1.Enabled := False;
Dm1.DSetCartorio.Post;

end;

procedure TFrmCartorios.BtSairClick(Sender: TObject);
begin
Close;
end;

procedure TFrmCartorios.FormActivate(Sender: TObject);
begin
Dm1.Transaction.StartTransaction;
Dm1.DSetCartorio.Open;
end;

procedure TFrmCartorios.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
Dm1.DSetCartorio.Close;
Dm1.Transaction.Commit;
end;

end.
