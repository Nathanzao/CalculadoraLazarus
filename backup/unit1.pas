unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls;

type

  { TCalculadora }
  TCalculadora = class(TForm)
    btn0: TButton;
    btn1: TButton;
    btn2: TButton;
    btn3: TButton;
    btn4: TButton;
    btn5: TButton;
    btn6: TButton;
    btn7: TButton;
    btn8: TButton;
    btn9: TButton;
    btnSoma: TButton;
    btnSub: TButton;
    btnMult: TButton;
    btnDiv: TButton;
    btnIgual: TButton;
    btnLimpar: TButton;
    edtVisor: TEdit;
    procedure btnIgualClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure NumeroClick(Sender: TObject);
    procedure OperacaoClick(Sender: TObject);

  private
    // A função Calcular foi removida daqui
    Numero1, Numero2: Double;
    Operacao: Char;
    NovaEntrada: Boolean;

  public
    { public declarations }
  end;

var
  Calculadora: TCalculadora;

implementation

{$R *.lfm}

{ TCalculadora }

procedure TCalculadora.FormCreate(Sender: TObject);
begin
  btnLimparClick(nil);
  Self.Caption := 'Calculadora Simples';
  edtVisor.ReadOnly := True;
end;


procedure TCalculadora.btnIgualClick(Sender: TObject);
var
  Resultado: Double;
begin
  if (edtVisor.Text <> '') and (Operacao <> #0) and (NovaEntrada = False) then
  begin
    Numero2 := StrToFloat(edtVisor.Text);

    case Operacao of
      '+': Resultado := Numero1 + Numero2;
      '-': Resultado := Numero1 - Numero2;
      '*': Resultado := Numero1 * Numero2;
      '/': Resultado := Numero1 / Numero2;
    else
      Resultado := 0;
    end;

    edtVisor.Text := FloatToStr(Resultado);
    NovaEntrada := True;
    Operacao := #0;
  end;
end;

procedure TCalculadora.btnLimparClick(Sender: TObject);
begin
  edtVisor.Clear;
  Numero1 := 0;
  Numero2 := 0;
  Operacao := #0;
  NovaEntrada := True;
end;

procedure TCalculadora.OperacaoClick(Sender: TObject);
begin
  if (edtVisor.Text <> '') and (NovaEntrada = False) then
  begin
    Numero1 := StrToFloat(edtVisor.Text);
    Operacao := (Sender as TButton).Caption[1];
    NovaEntrada := True;
  end;
end;

procedure TCalculadora.NumeroClick(Sender: TObject);
begin
  if NovaEntrada then
  begin
    edtVisor.Text := (Sender as TButton).Caption;
    NovaEntrada := False;
  end
  else
  begin
    if (edtVisor.Text = '0') then
      edtVisor.Text := (Sender as TButton).Caption
    else
      edtVisor.Text := edtVisor.Text + (Sender as TButton).Caption;
  end;
end;

end.
