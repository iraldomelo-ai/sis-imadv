unit EspecAdvog;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, Buttons, Grids, DBGrids, DB, StdCtrls, Mask, DBCtrls;

type
  TFrmEspecAdvog = class(TForm)
    Panel1: TPanel;
    BtNovo: TSpeedButton;
    BtEditar: TSpeedButton;
    BtSalvar: TSpeedButton;
    BtSair: TSpeedButton;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Codigo: TDBEdit;
    DataSource1: TDataSource;
    Label2: TLabel;
    Descricao: TDBEdit;
    DBGrid1: TDBGrid;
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
  FrmEspecAdvog: TFrmEspecAdvog;

implementation

uses UDm1;

{$R *.dfm}

procedure TFrmEspecAdvog.BtNovoClick(Sender: TObject);
Var N : Integer;
begin
Dm1.DSetEspecAdv.First;
If Dm1.DSetEspecAdv.FieldCount = 0 Then
N := 1
Else
Begin
Dm1.DSetEspecAdv.Last;
N := Dm1.DSetEspecAdvCOD_ESPECADVOG.AsInteger + 1;
end;
BtNovo.Enabled := False;
BtEditar.Enabled := False;
BtSalvar.Enabled := True;
BtSair.Enabled := False;
DBGrid1.Enabled := False;
GroupBox1.Enabled := True;
Dm1.DSetEspecAdv.Insert;
Dm1.DSetEspecAdvCOD_ESPECADVOG.AsInteger := N;
Descricao.SetFocus;
end;

procedure TFrmEspecAdvog.BtEditarClick(Sender: TObject);
begin
BtNovo.Enabled := False;
BtEditar.Enabled := False;
BtSalvar.Enabled := True;
BtSair.Enabled := False;
DBGrid1.Enabled := False;
GroupBox1.Enabled := True;
Dm1.DSetEspecAdv.Edit;
Descricao.SetFocus;
end;

procedure TFrmEspecAdvog.BtSalvarClick(Sender: TObject);
begin
BtNovo.Enabled := True;
BtEditar.Enabled := True;
BtSalvar.Enabled := False;
BtSair.Enabled := True;
DBGrid1.Enabled := True;
GroupBox1.Enabled := False;
Dm1.DSetEspecAdv.Post;
end;

procedure TFrmEspecAdvog.FormActivate(Sender: TObject);
begin
Dm1.Transaction.StartTransaction;
Dm1.DSetEspecAdv.Open;
end;

procedure TFrmEspecAdvog.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
Dm1.DSetEspecAdv.Close;
Dm1.Transaction.Commit;
end;

procedure TFrmEspecAdvog.BtSairClick(Sender: TObject);
begin
Close;
end;

end.
