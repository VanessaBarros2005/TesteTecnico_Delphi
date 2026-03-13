unit uFornecedoresService;

interface

uses
  System.SysUtils,
  uFornecedoresDAO;

const
  ESTADO_PARADO = 0;
  ESTADO_INCLUSAO = 1;
  ESTADO_ALTERACAO = 2;

type
  TFornecedoresService = class
  private
    FDAO: TFornecedoresDAO;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Salvar(AID: Integer; ANome: string; Estado: Integer);
    procedure Excluir(AID: Integer);
  end;

implementation

constructor TFornecedoresService.Create;
begin
  FDAO := TFornecedoresDAO.Create;
end;

destructor TFornecedoresService.Destroy;
begin
  FDAO.Free;
  inherited;
end;

procedure TFornecedoresService.Salvar(AID: Integer; ANome: string; Estado: Integer);
begin
  if Trim(ANome) = '' then
    raise Exception.Create('Nome obrigatorio.');

  if Estado = ESTADO_INCLUSAO then
    FDAO.Inserir(AID, ANome)
  else if Estado = ESTADO_ALTERACAO then
    FDAO.Alterar(AID, ANome);
end;

procedure TFornecedoresService.Excluir(AID: Integer);
begin
  FDAO.Excluir(AID);
end;

end.
