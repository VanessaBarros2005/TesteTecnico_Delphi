unit frlfopr;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  uModuloDados,
  RLReport,
  Data.DB,
  uRelacionamentoService;

type
  TF_RL_FOPR = class(TForm)
    BtnGerarRelatorio: TButton;
    RLReport1: TRLReport;
    DataSource1: TDataSource;
    RLBand1: TRLBand;
    RLLabel1: TRLLabel;
    RLBand2: TRLBand;
    RLLabel2: TRLLabel;
    RLLabel3: TRLLabel;
    RLLabel4: TRLLabel;
    RLDBText1: TRLDBText;
    RLDBText2: TRLDBText;
    RLDBText3: TRLDBText;
    RLBand3: TRLBand;
    procedure BtnGerarRelatorioClick(Sender: TObject);
  private
  public
  end;

var
  F_RL_FOPR: TF_RL_FOPR;

implementation

{$R *.DFM}

procedure TF_RL_FOPR.BtnGerarRelatorioClick(Sender: TObject);
var
  LService: TRelacionamentoService;
begin
  LService := TRelacionamentoService.Create;
  try
    LService.GerarDadosRelatorio(dmDados.qryRelatFinal);

    DataSource1.DataSet := dmDados.qryRelatFinal;
    RLReport1.DataSource := DataSource1;

    if dmDados.qryRelatFinal.IsEmpty then
    begin
      ShowMessage('A consulta não retornou dados.');
      Exit;
    end;

    RLReport1.PreviewModal;
  finally
    LService.Free;
  end;
end;

end.
