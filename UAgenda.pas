unit UAgenda;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, StdCtrls, Mask, DBCtrls, Grids, DBGrids, ComCtrls, ExtCtrls,
  Buttons, UConsAgenda;

type
  TFrmAgenda = class(TForm)
    Panel1: TPanel;
    MonthCalendar1: TMonthCalendar;
    DBGrid1: TDBGrid;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Codigo: TDBEdit;
    DataSource1: TDataSource;
    Label2: TLabel;
    Nome: TDBEdit;
    Label3: TLabel;
    Data: TDBEdit;
    Label4: TLabel;
    Hora: TDBEdit;
    Label5: TLabel;
    Fone: TDBEdit;
    Label6: TLabel;
    Celular: TDBEdit;
    Label7: TLabel;
    Email: TDBEdit;
    Label8: TLabel;
    Assunto: TDBEdit;
    BtAgendar: TSpeedButton;
    BtDesmarcar: TSpeedButton;
    BTConsultar: TSpeedButton;
    Btconfirmar: TSpeedButton;
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BtAgendarClick(Sender: TObject);
    procedure BtconfirmarClick(Sender: TObject);
    procedure BtDesmarcarClick(Sender: TObject);
    procedure BTConsultarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmAgenda: TFrmAgenda;

implementation

uses UDm1;

{$R *.dfm}

procedure TFrmAgenda.FormActivate(Sender: TObject);
begin
Dm1.Transaction.StartTransaction;
Dm1.DSetAgenda.Open;
end;

procedure TFrmAgenda.FormClose(Sender: TObject; var Action: TCloseAction);
begin
Dm1.DSetAgenda.Close;
Dm1.Transaction.Commit;
end;

procedure TFrmAgenda.BtAgendarClick(Sender: TObject);
Var N : Integer;
begin
Dm1.DSetAgenda.First;
If Dm1.DSetAgenda.FieldCount = 0 Then
N := 1
Else
Begin
Dm1.DSetAgenda.Last;
N := Dm1.DSetAgendaCODIGO.AsInteger + 1;
end;
BtAgendar.Enabled := False;
BtConfirmar.Enabled := True;
BTConsultar.Enabled := False;
BtDesmarcar.Enabled := False;
GroupBox1.Enabled := True;
Dbgrid1.Enabled := False;
Dm1.DSetAgenda.Insert;
Dm1.DSetAgendaCODIGO.AsInteger := N;
Nome.SetFocus;
End;


procedure TFrmAgenda.BtconfirmarClick(Sender: TObject);
begin
BtAgendar.Enabled := True;
BtConfirmar.Enabled := False;
BTConsultar.Enabled := True;
BtDesmarcar.Enabled := True;
GroupBox1.Enabled := False;
Dbgrid1.Enabled := True;
Dm1.DSetAgenda.Post;
end;

procedure TFrmAgenda.BtDesmarcarClick(Sender: TObject);
begin
If MessageDlg('Deseja desmarcar o compromisso ?',MtConfirmation,[MbYes,MBNo],0) = MrYes Then
Begin
Dm1.DSetAgenda.Delete;
BtAgendar.Enabled := True;
BtConfirmar.Enabled := False;
BTConsultar.Enabled := True;
BtDesmarcar.Enabled := True;
GroupBox1.Enabled := False;
Dbgrid1.Enabled := True;
end;
If Dm1.DSetAgenda.RecordCount = 0 Then
Begin
BtDesmarcar.Enabled := False;
end;
 end;

procedure TFrmAgenda.BTConsultarClick(Sender: TObject);
begin
FrmConsAgenda.ShowModal;
end;

end.
