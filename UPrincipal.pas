unit UPrincipal;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, Menus, ExtCtrls, Buttons, jpeg, UCliente,
  UClassCli, UCadAdvog, UAdvogContrat, WinSkinData, EspecAdvog,
  UCartorios, UJuizos, UCadAcoes, UPContrat, UProcessos,
  UAcomp, UAgenda, UContApag, UContAreceb, UBaixaContReceb, UBaixaContPag,
  UConsApagar, UConsAreceb, UConsCli, UConsAgenda, UConsRelCli, UConsRelCliN,
  URelClienteG, UConsRelCliG, UConsRelAdvogG, UConsRelAdvogN;

type
  TFrmPrincipal = class(TForm)
    StatusBar: TStatusBar;
    MainMenu1: TMainMenu;
    Cadastro1: TMenuItem;
    Movimentao1: TMenuItem;
    Financeiro1: TMenuItem;
    Consultas1: TMenuItem;
    Relatrios1: TMenuItem;
    Clientes1: TMenuItem;
    N1: TMenuItem;
    Advogados1: TMenuItem;
    Cartrios1: TMenuItem;
    Juzos1: TMenuItem;
    iposdeAes1: TMenuItem;
    PartesContratrias1: TMenuItem;
    N2: TMenuItem;
    Sair1: TMenuItem;
    Panel1: TPanel;
    BtAdvogados: TSpeedButton;
    BtProcessos: TSpeedButton;
    BtAcompanhamento: TSpeedButton;
    BtContApagar: TSpeedButton;
    BtContReceb: TSpeedButton;
    Cadastro2: TMenuItem;
    AdvogadosContratrios1: TMenuItem;
    Especialidades1: TMenuItem;
    Processos1: TMenuItem;
    Acompanhamento1: TMenuItem;
    AgendadoAdvogado1: TMenuItem;
    ContasaPagar1: TMenuItem;
    ContasaReceber1: TMenuItem;
    Lanamento1: TMenuItem;
    Baixa1: TMenuItem;
    Lanamento2: TMenuItem;
    Baixa2: TMenuItem;
    ContasaPagar2: TMenuItem;
    ContasaPagar3: TMenuItem;
    ContasaReceber2: TMenuItem;
    Timer1: TTimer;
    Panel2: TPanel;
    Cliente1: TMenuItem;
    Consultar1: TMenuItem;
    Agenda1: TMenuItem;
    BtAgenda: TSpeedButton;
    Cliente2: TMenuItem;
    PorCdigo1: TMenuItem;
    PorNome1: TMenuItem;
    Geral1: TMenuItem;
    Advogados2: TMenuItem;
    PorNome2: TMenuItem;
    Geral2: TMenuItem;
    AdvogadosContratrios2: TMenuItem;
    PorNome3: TMenuItem;
    Geral3: TMenuItem;
    PartesContratrias2: TMenuItem;
    PorNome4: TMenuItem;
    Geral4: TMenuItem;
    Processos2: TMenuItem;
    PorCdigo2: TMenuItem;
    PorPasta1: TMenuItem;
    Geral5: TMenuItem;
    ContasaPagar4: TMenuItem;
    ContasaReceber3: TMenuItem;
    NoPagas1: TMenuItem;
    Pagas1: TMenuItem;
    NoPagas2: TMenuItem;
    Pagas2: TMenuItem;
    BtClientes: TSpeedButton;
    procedure Clientes1Click(Sender: TObject);
    procedure ClassificaodeClientes1Click(Sender: TObject);
    procedure Cadastro2Click(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure AdvogadosContratrios1Click(Sender: TObject);
    procedure Especialidades1Click(Sender: TObject);
    procedure Sair1Click(Sender: TObject);
    procedure Cartrios1Click(Sender: TObject);
    procedure Juzos1Click(Sender: TObject);
    procedure iposdeAes1Click(Sender: TObject);
    procedure PartesContratrias1Click(Sender: TObject);
    procedure Processos1Click(Sender: TObject);
    procedure Acompanhamento1Click(Sender: TObject);
    procedure AgendadoAdvogado1Click(Sender: TObject);
    procedure Lanamento1Click(Sender: TObject);
    procedure Lanamento2Click(Sender: TObject);
    procedure Baixa2Click(Sender: TObject);
    procedure Baixa1Click(Sender: TObject);
    procedure ContasaPagar3Click(Sender: TObject);
    procedure ContasaReceber2Click(Sender: TObject);
    procedure BtClientesClick(Sender: TObject);
    procedure BtAdvogadosClick(Sender: TObject);
    procedure BtProcessosClick(Sender: TObject);
    procedure BtAcompanhamentoClick(Sender: TObject);
    procedure BtContApagarClick(Sender: TObject);
    procedure BtContRecebClick(Sender: TObject);
    procedure Consultar1Click(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure Agenda1Click(Sender: TObject);
    procedure BtAgendaClick(Sender: TObject);
    procedure PorCdigo1Click(Sender: TObject);
    procedure PorNome1Click(Sender: TObject);
    procedure Geral1Click(Sender: TObject);
    procedure Geral2Click(Sender: TObject);
    procedure PorNome2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmPrincipal: TFrmPrincipal;

implementation

{$R *.dfm}

procedure TFrmPrincipal.Clientes1Click(Sender: TObject);
begin
FrmCliente.ShowModal;
end;

procedure TFrmPrincipal.ClassificaodeClientes1Click(Sender: TObject);
begin
FrmClassCli.ShowModal;
end;

procedure TFrmPrincipal.Cadastro2Click(Sender: TObject);
begin
FrmAdvogados.ShowModal;
end;

procedure TFrmPrincipal.Timer1Timer(Sender: TObject);
begin
StatusBar.Panels [1].Text := FormatDateTime('dd/mm/yyyy',date);
end;

procedure TFrmPrincipal.AdvogadosContratrios1Click(Sender: TObject);
begin
FrmAdvogContrat.ShowModal;
end;

procedure TFrmPrincipal.Especialidades1Click(Sender: TObject);
begin
FrmEspecAdvog.ShowModal
end;

procedure TFrmPrincipal.Sair1Click(Sender: TObject);
begin
Close;
end;

procedure TFrmPrincipal.Cartrios1Click(Sender: TObject);
begin
FrmCartorios.ShowModal;
end;

procedure TFrmPrincipal.Juzos1Click(Sender: TObject);
begin
FrmJuizos.ShowModal;
end;

procedure TFrmPrincipal.iposdeAes1Click(Sender: TObject);
begin
FrmCadAcoes.ShowModal;
end;

procedure TFrmPrincipal.PartesContratrias1Click(Sender: TObject);
begin
FrmPContrat.ShowModal;
end;

procedure TFrmPrincipal.Processos1Click(Sender: TObject);
begin
FrmProcessos.ShowModal;
end;

procedure TFrmPrincipal.Acompanhamento1Click(Sender: TObject);
begin
FrmAcomp.ShowModal;
end;

procedure TFrmPrincipal.AgendadoAdvogado1Click(Sender: TObject);
begin
FrmAgenda.ShowModal;
end;

procedure TFrmPrincipal.Lanamento1Click(Sender: TObject);
begin
FrmContApag.ShowModal;
end;

procedure TFrmPrincipal.Lanamento2Click(Sender: TObject);
begin
FrmContAreceb.ShowModal;
end;

procedure TFrmPrincipal.Baixa2Click(Sender: TObject);
begin
FrmBaixaContReceb.ShowModal;
end;

procedure TFrmPrincipal.Baixa1Click(Sender: TObject);
begin
FrmBaixaContPag.ShowModal;
end;

procedure TFrmPrincipal.ContasaPagar3Click(Sender: TObject);
begin
FrmConsApagar.ShowModal;
end;

procedure TFrmPrincipal.ContasaReceber2Click(Sender: TObject);
begin
FrmConsAReceb.ShowModal;
end;

procedure TFrmPrincipal.BtClientesClick(Sender: TObject);
begin
FrmCliente.ShowModal;
end;

procedure TFrmPrincipal.BtAdvogadosClick(Sender: TObject);
begin
FrmAdvogados.ShowModal;
end;

procedure TFrmPrincipal.BtProcessosClick(Sender: TObject);
begin
FrmProcessos.ShowModal;
end;

procedure TFrmPrincipal.BtAcompanhamentoClick(Sender: TObject);
begin
FrmAcomp.ShowModal;
end;

procedure TFrmPrincipal.BtContApagarClick(Sender: TObject);
begin
FrmContApag.ShowModal;
end;

procedure TFrmPrincipal.BtContRecebClick(Sender: TObject);
begin
FrmContAreceb.ShowModal;
end;

procedure TFrmPrincipal.Consultar1Click(Sender: TObject);
begin
FrmConsCli.ShowModal;
end;

procedure TFrmPrincipal.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
If Application.MessageBox('Sair do sistema ?','Advogar',Mb_YesNo)= IdYes Then
CanClose := True
Else
CanClose := False;
end;

procedure TFrmPrincipal.Agenda1Click(Sender: TObject);
begin
FrmConsAgenda.ShowModal;
end;

procedure TFrmPrincipal.BtAgendaClick(Sender: TObject);
begin
FrmAgenda.ShowModal;
end;

procedure TFrmPrincipal.PorCdigo1Click(Sender: TObject);
begin
FrmConsRelCli.ShowModal;
end;

procedure TFrmPrincipal.PorNome1Click(Sender: TObject);
begin
FrmConsRelCliN.ShowModal;
end;

procedure TFrmPrincipal.Geral1Click(Sender: TObject);
begin
FrmConsRelCliG.ShowModal;
end;

procedure TFrmPrincipal.Geral2Click(Sender: TObject);
begin
FrmConsRelAdvogG.ShowModal;
end;

procedure TFrmPrincipal.PorNome2Click(Sender: TObject);
begin
FrmConsRelAdvogN.ShowModal;
end;

end.
