unit UClassCli;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, Buttons, DB, Mask, DBCtrls, Grids, DBGrids;

type
  TFrmClassCli = class(TForm)
    Panel1: TPanel;
    BtNovo: TSpeedButton;
    BtEditar: TSpeedButton;
    BtSalvar: TSpeedButton;
    BtSair: TSpeedButton;
    Label1: TLabel;
    Codigo: TDBEdit;
    DataSource1: TDataSource;
    Label2: TLabel;
    Descricao: TDBEdit;
    DBGrid1: TDBGrid;
    GroupBox1: TGroupBox;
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
  FrmClassCli: TFrmClassCli;

implementation

uses UDm1;

{$R *.dfm}

procedure TFrmClassCli.BtNovoClick(Sender: TObject);
Var N : Integer;
begin
Dm1.DSetClassCli.First;
If Dm1.DSetClassCli.FieldCount = 0 Then
N := 1
Else
Begin
Dm1.DSetClassCli.Last;
N := Dm1.DSetClassCliCOD_CLASSICLI.AsInteger + 1;
end;
BtNovo.Enabled := False;
BtEditar.Enabled := False;
BtSalvar.Enabled := True;
BtSair.Enabled := False;
DBGrid1.Enabled := False;
GroupBox1.Enabled := True;
Dm1.DSetClassCli.Insert;
Dm1.DSetClassCliCOD_CLASSICLI.AsInteger := N;
Descricao.SetFocus;
end;

procedure TFrmClassCli.BtEditarClick(Sender: TObject);
begin
BtNovo.Enabled := False;
BtEditar.Enabled := False;
BtSalvar.Enabled := True;
BtSair.Enabled := False;
DBGrid1.Enabled := False;
GroupBox1.Enabled := True;
Dm1.DSetClassCli.Edit;
Descricao.SetFocus;
end;

procedure TFrmClassCli.BtSalvarClick(Sender: TObject);
begin
BtNovo.Enabled := True;
BtEditar.Enabled := True;
BtSalvar.Enabled := False;
BtSair.Enabled := True;
DBGrid1.Enabled := True;
GroupBox1.Enabled := False;
Dm1.DSetClassCli.Post;
end;

procedure TFrmClassCli.FormActivate(Sender: TObject);
begin
Dm1.Transaction.StartTransaction;
Dm1.DSetClassCli.Open;
end;

procedure TFrmClassCli.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
Dm1.DSetClassCli.Close;
Dm1.Transaction.Commit;
end;

procedure TFrmClassCli.BtSairClick(Sender: TObject);
begin
Close;
end;

end.
