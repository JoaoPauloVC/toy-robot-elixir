defmodule ToyRobot.InterpretadorComandosTest do
  use ExUnit.Case, async: true
  alias ToyRobot.InterpretadorComandos
  doctest InterpretadorComandos

  test "interpreta todos os tipos de comandos" do
    comandos = ["POSICIONAR 1,2,NORTE", "MOVER", "ESQUERDA", "DIREITA", "REPORTAR"]

    assert comandos |> InterpretadorComandos.interpretar_lista() == [
             {:posicionar, %{norte: 1, leste: 2, direcao: :norte}},
             :mover,
             :rotacionar_esquerda,
             :rotacionar_direita,
             :reportar
           ]
  end

  test "marca um comando quando ele é inválido" do
    comandos = ["RODAR", "GIRAR", "DESTRUIR"]
    output = comandos |> InterpretadorComandos.interpretar_lista()

    assert output ==
             [
               {:comando_invalido, "RODAR"},
               {:comando_invalido, "GIRAR"},
               {:comando_invalido, "DESTRUIR"}
             ]
  end
end
