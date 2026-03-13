unit fmenu;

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
  uModuloDados,
  fcadforn,
  fcadprod,
  frelfopr,
  frlfopr;

type
  TF_MENU = class(TForm)
    BtnFornecedores: TButton;
    BtnProdutos: TButton;
    BtnRelFornProdut: TButton;
    BtnRelatorio: TButton;
    procedure FormCreate(Sender: TObject);
    procedure BtnFornecedoresClick(Sender: TObject);
    procedure BtnProdutosClick(Sender: TObject);
    procedure BtnRelFornProdutClick(Sender: TObject);
    procedure BtnRelatorioClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  F_MENU: TF_MENU;

implementation

{$R *.DFM}

procedure TF_MENU.BtnFornecedoresClick(Sender: TObject);
begin
  if not Assigned(F_CAD_FORN) then
    F_CAD_FORN := TF_CAD_FORN.Create(Self);
  F_CAD_FORN.ShowModal;
end;

procedure TF_MENU.BtnProdutosClick(Sender: TObject);
begin
  if not Assigned(F_CAD_PROD) then
    F_CAD_PROD := TF_CAD_PROD.Create(Self);
  F_CAD_PROD.ShowModal;
end;

procedure TF_MENU.BtnRelatorioClick(Sender: TObject);
begin
  if not Assigned(F_RL_FOPR) then
    F_RL_FOPR := TF_RL_FOPR.Create(Self);
  F_RL_FOPR.ShowModal;
end;

procedure TF_MENU.BtnRelFornProdutClick(Sender: TObject);
begin
  if not Assigned(F_REL_FOPR) then
    F_REL_FOPR := TF_REL_FOPR.Create(Self);
  F_REL_FOPR.ShowModal;
end;

procedure TF_MENU.FormCreate(Sender: TObject);
begin
   dmDados.Conexao_banco.Connected := True
end;

end.
