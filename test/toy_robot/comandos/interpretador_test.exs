defmodule ToyRobot.Comandos.InterpretadorTest do
  use ExUnit.Case, async: true
  alias ToyRobot.Comandos.Interpretador
  doctest Interpretador

  test "interpreta todos os tipos de comandos" do
    comandos = ["POSICIONAR 1,2,NORTE", "MOVER", "ESQUERDA", "DIREITA", "REPORTAR"]

    assert comandos |> Interpretador.interpretar_lista() == [
             {:posicionar, %{norte: 1, leste: 2, direcao: :norte}},
             :mover,
             :rotacionar_esquerda,
             :rotacionar_direita,
             :reportar
           ]
  end

  test "marca um comando quando ele é inválido" do
    comandos = ["RODAR", "GIRAR", "DESTRUIR"]
    output = comandos |> Interpretador.interpretar_lista()

    assert output ==
             [
               {:comando_invalido, "RODAR"},
               {:comando_invalido, "GIRAR"},
               {:comando_invalido, "DESTRUIR"}
             ]
  end
end
