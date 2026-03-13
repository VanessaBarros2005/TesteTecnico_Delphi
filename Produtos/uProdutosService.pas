unit uProdutosService;

interface

uses
  System.SysUtils,
  uProdutosDAO;

const
  ESTADO_PARADO = 0;
  ESTADO_INCLUSAO = 1;
  ESTADO_ALTERACAO = 2;

type
  TProdutosService = class
  private
    FDAO: TProdutosDAO;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Salvar(AID: string; ANome: string; AValor: Currency; Estado: Integer);
    procedure Excluir(AID: string);
    procedure AlterarProdutoCompleto(ACodigo, ANome, AValor: string);
    function ObterValor(ACodigo: string): Currency;
  end;

implementation

uses uModuloDados;

procedure TProdutosService.AlterarProdutoCompleto(ACodigo, ANome,
  AValor: string);
begin
  dmDados.Conexao_banco.StartTransaction;
  try
    FDAO.AtualizarProdutoComValor(ACodigo, ANome, AValor);
    dmDados.Conexao_banco.Commit;
  except
    dmDados.Conexao_banco.Rollback;
    raise;
  end;
end;

constructor TProdutosService.Create;
begin
  FDAO := TProdutosDAO.Create;
end;

destructor TProdutosService.Destroy;
begin
  FDAO.Free;
  inherited;
end;

procedure TProdutosService.Salvar(AID: string; ANome: string; AValor: Currency; Estado: Integer);
var
  LCodFor: Integer;
begin
  if Trim(ANome) = '' then
    raise Exception.Create('Nome do produto obrigatorio.');

  if AValor <= 0 then
    raise Exception.Create('Valor deve ser maior que zero.');

  LCodFor := FDAO.BuscarPrimeiroFornecedor;

  if Estado = ESTADO_INCLUSAO then
    FDAO.Inserir(AID, ANome, AValor, LCodFor)
  else
    FDAO.Alterar(AID, ANome, AValor, LCodFor);
end;

procedure TProdutosService.Excluir(AID: string);
begin
  if Trim(AID) <> '' then
    FDAO.Excluir(AID);
end;

function TProdutosService.ObterValor(ACodigo: string): Currency;
begin
  Result := FDAO.BuscarValorRelacionamento(ACodigo);
end;

end.
