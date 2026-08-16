unit UBaixaContPag;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Buttons, DB, Mask, DBCtrls, Grids, DBGrids;

type
  TFrmBaixaContPag = class(TForm)
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    BtLancar: TSpeedButton;
    BtConfirmar: TSpeedButton;
    Btcancelar: TSpeedButton;
    BtConsultar: TSpeedButton;
    BtSair: TSpeedButton;
    Label2: TLabel;
    Label1: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label3: TLabel;
    Label7: TLabel;
    Label6: TLabel;
    Label12: TLabel;
    Panel2: TPanel;
    Label11: TLabel;
    DBText1: TDBText;
    DBText2: TDBText;
    DBText3: TDBText;
    DBText4: TDBText;
    DBText5: TDBText;
    DBText6: TDBText;
    DBText7: TDBText;
    DBText8: TDBText;
    DBText9: TDBText;
    Panel3: TPanel;
    Label8: TLabel;
    DBEdit1: TDBEdit;
    DataSource1: TDataSource;
    Label9: TLabel;
    DBEdit2: TDBEdit;
    Panel4: TPanel;
    Label13: TLabel;
    Edit1: TEdit;
    BtOk: TSpeedButton;
    DBGrid1: TDBGrid;
    procedure BtOkClick(Sender: TObject);
    procedure BtLancarClick(Sender: TObject);
    procedure BtConfirmarClick(Sender: TObject);
    procedure BtcancelarClick(Sender: TObject);
    procedure BtConsultarClick(Sender: TObject);
    procedure BtSairClick(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmBaixaContPag: TFrmBaixaContPag;

implementation

uses UDm1;

{$R *.dfm}

procedure TFrmBaixaContPag.BtOkClick(Sender: TObject);
begin
BtLancar.Enabled := True;
BtConfirmar.Enabled := False;
BtConsultar.Enabled := False;
BtSair.Enabled := False;
Panel4.Visible := False;
end;

procedure TFrmBaixaContPag.BtLancarClick(Sender: TObject);
begin
Dm1.DSetContApag.Edit;
Panel3.Enabled := True;
Btlancar.Enabled := False;
BtConfirmar.Enabled := True;
BtCancelar.Enabled := True;
BtConsultar.Enabled := False;
BtSair.Enabled := False;
DBEdit1.SetFocus;
end;

procedure TFrmBaixaContPag.BtConfirmarClick(Sender: TObject);
begin
Dm1.DSetContApagSITUACAO.Value := 'Pago !';
Dm1.DSetContApag.Post;
Panel3.Enabled := False;
Btlancar.Enabled := False;
BtConfirmar.Enabled := False;
BtCancelar.Enabled := False;
BtConsultar.Enabled := True;
BtSair.Enabled := True;
end;

procedure TFrmBaixaContPag.BtcancelarClick(Sender: TObject);
begin
Dm1.DSetContApag.Cancel;
Panel3.Enabled := False;
Btlancar.Enabled := False;
BtConfirmar.Enabled := False;
BtCancelar.Enabled := False;
BtConsultar.Enabled := True;
BtSair.Enabled := True;
end;

procedure TFrmBaixaContPag.BtConsultarClick(Sender: TObject);
begin
Panel4.Visible := True;
end;

procedure TFrmBaixaContPag.BtSairClick(Sender: TObject);
begin
Close;
end;

procedure TFrmBaixaContPag.Edit1Change(Sender: TObject);
begin
Dm1.DSetContApag.Locate('CODAPAGAR',Edit1.Text,[LocaseInsensitive,Lopartialkey]);
end;

procedure TFrmBaixaContPag.FormActivate(Sender: TObject);
begin
Dm1.Transaction.StartTransaction;
Dm1.DSetContApag.Open;
end;

procedure TFrmBaixaContPag.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
Dm1.DSetContApag.Close;
Dm1.Transaction.Commit;
end;

end.
