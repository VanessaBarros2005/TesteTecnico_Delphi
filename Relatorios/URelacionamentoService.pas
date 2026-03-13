unit uRelacionamentoService;

interface

uses
  System.SysUtils, FireDAC.Comp.Client, URelacionamentoDAO;

type
  TRelacionamentoService = class
  private
    FDAO: TRelacionamentoDAO;
  public
    constructor Create;
    destructor Destroy; override;
    procedure ListarTudo(AQry: TFDQuery);
    procedure GerarDadosRelatorio(AQry: TFDQuery);
    procedure VincularProduto(ACodFor: Integer; ACodPro: string);
    procedure DesvincularProduto(ACodFor: Integer; ACodPro: string);
    procedure CarregarListasAuxiliares(AQryFor, AQryPro: TFDQuery);
  end;

implementation

constructor TRelacionamentoService.Create;
begin
  FDAO := TRelacionamentoDAO.Create;
end;

destructor TRelacionamentoService.Destroy;
begin
  FDAO.Free;
  inherited;
end;

procedure TRelacionamentoService.VincularProduto(ACodFor: Integer; ACodPro: string);
begin
  FDAO.InserirVinculo(ACodFor, ACodPro, 0);
end;

procedure TRelacionamentoService.ListarTudo(AQry: TFDQuery);
begin
  FDAO.ListarRelacionamentoCompleto(AQry);
end;

procedure TRelacionamentoService.GerarDadosRelatorio(AQry: TFDQuery);
begin
  FDAO.ListarParaRelatorio(AQry);
end;

procedure TRelacionamentoService.DesvincularProduto(ACodFor: Integer; ACodPro: string);
begin
  FDAO.ExcluirVinculo(ACodFor, ACodPro);
end;

procedure TRelacionamentoService.CarregarListasAuxiliares(AQryFor, AQryPro: TFDQuery);
begin
  FDAO.ObterListaFornecedores(AQryFor);
  FDAO.ObterListaProdutos(AQryPro);
end;

end.
