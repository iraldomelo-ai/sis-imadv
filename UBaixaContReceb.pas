unit UBaixaContReceb;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Buttons, DBCtrls, DB, Mask, Grids, DBGrids;

type
  TFrmBaixaContReceb = class(TForm)
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    BtLancar: TSpeedButton;
    BtConfirmar: TSpeedButton;
    BtCancelar: TSpeedButton;
    BtConsultar: TSpeedButton;
    BtSair: TSpeedButton;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label3: TLabel;
    Label7: TLabel;
    Label10: TLabel;
    Label6: TLabel;
    Label9: TLabel;
    Panel2: TPanel;
    Label8: TLabel;
    DBText1: TDBText;
    DBText2: TDBText;
    DBText3: TDBText;
    DBText4: TDBText;
    DBText5: TDBText;
    DBText6: TDBText;
    DBText7: TDBText;
    DBText8: TDBText;
    DBText9: TDBText;
    DBText10: TDBText;
    Panel3: TPanel;
    Label11: TLabel;
    DBEdit1: TDBEdit;
    DataSource1: TDataSource;
    Label12: TLabel;
    DBEdit2: TDBEdit;
    Panel4: TPanel;
    Edit1: TEdit;
    Label13: TLabel;
    DBGrid1: TDBGrid;
    BtOk: TSpeedButton;
    procedure BtOkClick(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure BtLancarClick(Sender: TObject);
    procedure BtConfirmarClick(Sender: TObject);
    procedure BtCancelarClick(Sender: TObject);
    procedure BtConsultarClick(Sender: TObject);
    procedure BtSairClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmBaixaContReceb: TFrmBaixaContReceb;

implementation

uses UDm1;

{$R *.dfm}

procedure TFrmBaixaContReceb.BtOkClick(Sender: TObject);
begin
BtLancar.Enabled := True;
BtConfirmar.Enabled := False;
BtConsultar.Enabled := False;
BtSair.Enabled := False;
Panel4.Visible := False;
end;

procedure TFrmBaixaContReceb.Edit1Change(Sender: TObject);
begin
Dm1.DSetContAreceb.Locate('CODRECEB',Edit1.Text,[LocaseInsensitive,Lopartialkey]);
end;

procedure TFrmBaixaContReceb.BtLancarClick(Sender: TObject);
begin
Dm1.DSetContAreceb.Edit;
Panel3.Enabled := True;
Btlancar.Enabled := False;
BtConfirmar.Enabled := True;
BtCancelar.Enabled := True;
BtConsultar.Enabled := False;
BtSair.Enabled := False;
DBEdit1.SetFocus;
end;

procedure TFrmBaixaContReceb.BtConfirmarClick(Sender: TObject);
begin
Dm1.DSetContArecebSITUACAO.Value := 'Pago !';
Dm1.DSetContAreceb.Post;
Panel3.Enabled := False;
Btlancar.Enabled := False;
BtConfirmar.Enabled := False;
BtCancelar.Enabled := False;
BtConsultar.Enabled := True;
BtSair.Enabled := True;
end;

procedure TFrmBaixaContReceb.BtCancelarClick(Sender: TObject);
begin
Dm1.DSetContAreceb.Cancel;
Panel3.Enabled := False;
Btlancar.Enabled := False;
BtConfirmar.Enabled := False;
BtCancelar.Enabled := False;
BtConsultar.Enabled := True;
BtSair.Enabled := True;
end;

procedure TFrmBaixaContReceb.BtConsultarClick(Sender: TObject);
begin
Panel4.Visible := True;
end;

procedure TFrmBaixaContReceb.BtSairClick(Sender: TObject);
begin
Close;
end;

procedure TFrmBaixaContReceb.FormActivate(Sender: TObject);
begin
Dm1.Transaction.StartTransaction;
Dm1.DSetContAreceb.Open;
end;

procedure TFrmBaixaContReceb.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
Dm1.DSetContAreceb.Close;
Dm1.Transaction.Commit;
end;

end.
