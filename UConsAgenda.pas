unit UConsAgenda;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Buttons, StdCtrls, Mask, ExtCtrls, Grids, DBGrids, DB,
  IBCustomDataSet, IBQuery;

type
  TFrmConsAgenda = class(TForm)
    DBGrid1: TDBGrid;
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    MaskEdit1: TMaskEdit;
    MaskEdit2: TMaskEdit;
    BtExecutar: TSpeedButton;
    IBQuery1: TIBQuery;
    DataSource1: TDataSource;
    procedure MaskEdit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BtExecutarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmConsAgenda: TFrmConsAgenda;

implementation

uses UDm1;

{$R *.dfm}

procedure TFrmConsAgenda.MaskEdit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if key = 13 then
         maskedit2.SetFocus;
end;

procedure TFrmConsAgenda.BtExecutarClick(Sender: TObject);
begin
 if strtodate(MaskEdit1.Text) > strtodate(MaskEdit2.Text) then
  showmessage('A Segunda Data Deve ser Maior que a Primeira!!!')
 else
   begin
IBquery1.Close;
IBQuery1.ParamByName('data1').Value:=StrToDate(MaskEdit1.Text);
IBquery1.ParamByName('data2').Value:=StrToDate(MaskEdit2.Text);
IBquery1.Open;
MaskEdit1.Clear;
MaskEdit2.Clear;
End;
End;
end.
