program TesteProg;

uses
  Vcl.Forms,
  fmenu in 'fmenu.pas' {F_MENU},
  fcadforn in 'Fornecedores\fcadforn.pas' {F_CAD_FORN},
  fcadprod in 'Produtos\fcadprod.pas' {F_CAD_PROD},
  frelfopr in 'Relatorios\frelfopr.pas' {F_REL_FOPR},
  frlfopr in 'Relatorios\frlfopr.pas' {F_RL_FOPR},
  uModuloDados in 'DataModulo\uModuloDados.pas' {dmDados: TDataModule},
  uFornecedoresDAO in 'Fornecedores\uFornecedoresDAO.pas',
  uFornecedoresService in 'Fornecedores\uFornecedoresService.pas',
  uProdutosDAO in 'Produtos\uProdutosDAO.pas',
  uProdutosService in 'Produtos\uProdutosService.pas',
  URelacionamentoService in 'Relatorios\URelacionamentoService.pas',
  URelacionamentoDAO in 'Relatorios\URelacionamentoDAO.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TdmDados, dmDados);
  Application.CreateForm(TF_MENU, F_MENU);
  Application.CreateForm(TF_CAD_FORN, F_CAD_FORN);
  Application.CreateForm(TF_CAD_PROD, F_CAD_PROD);
  Application.CreateForm(TF_REL_FOPR, F_REL_FOPR);
  Application.CreateForm(TF_RL_FOPR, F_RL_FOPR);
  Application.Run;
end.
