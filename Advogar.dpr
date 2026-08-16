program Advogar;

uses
  Forms,
  UPrincipal in 'UPrincipal.pas' {FrmPrincipal},
  UDm1 in 'UDm1.pas' {DM1: TDataModule},
  UCliente in 'UCliente.pas' {FrmCliente},
  UClassCli in 'UClassCli.pas' {FrmClassCli},
  UCadAdvog in 'UCadAdvog.pas' {FrmAdvogados},
  UAdvogContrat in 'UAdvogContrat.pas' {FrmAdvogContrat},
  EspecAdvog in 'EspecAdvog.pas' {FrmEspecAdvog},
  UCartorios in 'UCartorios.pas' {FrmCartorios},
  UJuizos in 'UJuizos.pas' {FrmJuizos},
  UCadAcoes in 'UCadAcoes.pas' {FrmCadAcoes},
  UPContrat in 'UPContrat.pas' {FrmPContrat},
  UProcessos in 'UProcessos.pas' {FrmProcessos},
  UAcomp in 'UAcomp.pas' {FrmAcomp},
  UAgenda in 'UAgenda.pas' {FrmAgenda},
  UContApag in 'UContApag.pas' {FrmContApag},
  UContAreceb in 'UContAreceb.pas' {FrmContAreceb},
  UBaixaContPag in 'UBaixaContPag.pas' {FrmBaixaContPag},
  UBaixaContReceb in 'UBaixaContReceb.pas' {FrmBaixaContReceb},
  UConsApagar in 'UConsApagar.pas' {FrmConsApagar},
  UConsAreceb in 'UConsAreceb.pas' {FrmConsAReceb},
  UConsCli in 'UConsCli.pas' {FrmConsCli},
  UConsAgenda in 'UConsAgenda.pas' {FrmConsAgenda},
  UConsRelCli in 'UConsRelCli.pas' {FrmConsRelCli},
  URelClienteC in 'URelClienteC.pas' {FrmRelClienteC},
  UConsRelCliN in 'UConsRelCliN.pas' {FrmConsRelCliN},
  URelClienteN in 'URelClienteN.pas' {FrmRelClienteN},
  URelClienteG in 'URelClienteG.pas' {FrmRelClienteG},
  UConsRelCliG in 'UConsRelCliG.pas' {FrmConsRelCliG},
  UConsRelAdvogG in 'UConsRelAdvogG.pas' {FrmConsRelAdvogG},
  URelAdvogG in 'URelAdvogG.pas' {FrmRelAdvogG},
  UConsRelAdvogN in 'UConsRelAdvogN.pas' {FrmConsRelAdvogN},
  URelAdvogN in 'URelAdvogN.pas' {FrmRelAdvogN};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TFrmPrincipal, FrmPrincipal);
  Application.CreateForm(TDM1, DM1);
  Application.CreateForm(TFrmCliente, FrmCliente);
  Application.CreateForm(TFrmClassCli, FrmClassCli);
  Application.CreateForm(TFrmAdvogados, FrmAdvogados);
  Application.CreateForm(TFrmAdvogContrat, FrmAdvogContrat);
  Application.CreateForm(TFrmEspecAdvog, FrmEspecAdvog);
  Application.CreateForm(TFrmCartorios, FrmCartorios);
  Application.CreateForm(TFrmJuizos, FrmJuizos);
  Application.CreateForm(TFrmCadAcoes, FrmCadAcoes);
  Application.CreateForm(TFrmPContrat, FrmPContrat);
  Application.CreateForm(TFrmProcessos, FrmProcessos);
  Application.CreateForm(TFrmAcomp, FrmAcomp);
  Application.CreateForm(TFrmAgenda, FrmAgenda);
  Application.CreateForm(TFrmContApag, FrmContApag);
  Application.CreateForm(TFrmContAreceb, FrmContAreceb);
  Application.CreateForm(TFrmBaixaContPag, FrmBaixaContPag);
  Application.CreateForm(TFrmBaixaContReceb, FrmBaixaContReceb);
  Application.CreateForm(TFrmConsApagar, FrmConsApagar);
  Application.CreateForm(TFrmConsAReceb, FrmConsAReceb);
  Application.CreateForm(TFrmConsCli, FrmConsCli);
  Application.CreateForm(TFrmConsAgenda, FrmConsAgenda);
  Application.CreateForm(TFrmConsRelCli, FrmConsRelCli);
  Application.CreateForm(TFrmRelClienteC, FrmRelClienteC);
  Application.CreateForm(TFrmConsRelCliN, FrmConsRelCliN);
  Application.CreateForm(TFrmRelClienteN, FrmRelClienteN);
  Application.CreateForm(TFrmRelClienteG, FrmRelClienteG);
  Application.CreateForm(TFrmConsRelCliG, FrmConsRelCliG);
  Application.CreateForm(TFrmConsRelAdvogG, FrmConsRelAdvogG);
  Application.CreateForm(TFrmRelAdvogG, FrmRelAdvogG);
  Application.CreateForm(TFrmConsRelAdvogN, FrmConsRelAdvogN);
  Application.CreateForm(TFrmRelAdvogN, FrmRelAdvogN);
  Application.Run;
end.
