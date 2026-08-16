unit UJuizos;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, DB, Mask, DBCtrls;

type
  TFrmJuizos = class(TForm)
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
    Label3: TLabel;
    Endereco: TDBEdit;
    Label4: TLabel;
    Fone: TDBEdit;
    Label5: TLabel;
    Contato: TDBEdit;
    DBGrid1: TDBGrid;
    procedure BtSairClick(Sender: TObject);
    procedure BtNovoClick(Sender: TObject);
    procedure BtEditarClick(Sender: TObject);
    procedure BtSalvarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmJuizos: TFrmJuizos;

implementation

uses UDm1;

{$R *.dfm}

procedure TFrmJuizos.BtSairClick(Sender: TObject);
begin
Close;
end;

procedure TFrmJuizos.BtNovoClick(Sender: TObject);
Var N : Integer;
begin
Dm1.DSetJuizo.First;
If Dm1.DSetJuizo.FieldCount = 0 Then
N := 1
Else
Begin
Dm1.DSetJuizo.Last;
N := Dm1.DSetJuizoCOD_JUIZO.AsInteger + 1;
end;
BtNovo.Enabled := False;
BtEditar.Enabled := False;
BtSalvar.Enabled := True;
BtSair.Enabled := False;
DBGrid1.Enabled := False;
GroupBox1.Enabled := True;
Dm1.DSetJuizo.Insert;
Dm1.DSetJuizoCOD_JUIZO.AsInteger := N;
Descricao.SetFocus;
end;


procedure TFrmJuizos.BtEditarClick(Sender: TObject);
begin
BtNovo.Enabled := False;
BtEditar.Enabled := False;
BtSalvar.Enabled := True;
BtSair.Enabled := False;
DBGrid1.Enabled := False;
GroupBox1.Enabled := True;
Dm1.DSetJuizo.Edit;
Descricao.SetFocus;

end;

procedure TFrmJuizos.BtSalvarClick(Sender: TObject);
begin
BtNovo.Enabled := True;
BtEditar.Enabled := True;
BtSalvar.Enabled := False;
BtSair.Enabled := True;
DBGrid1.Enabled := True;
GroupBox1.Enabled := False;
Dm1.DSetJuizo.Post;
end;

procedure TFrmJuizos.FormActivate(Sender: TObject);
begin
Dm1.Transaction.StartTransaction;
Dm1.DSetJuizo.Open;
end;

procedure TFrmJuizos.FormClose(Sender: TObject; var Action: TCloseAction);
begin
Dm1.DSetJuizo.Close;
Dm1.Transaction.Commit;
end;

end.
