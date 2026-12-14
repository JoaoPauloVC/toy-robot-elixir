defmodule ToyRobot.InterpretadorComandos do
  @doc """
  Interpreta comandos de uma lista de comandos, preparando-os para serem rodados.

  ## Examples

  	iex> alias ToyRobot.InterpretadorComandos
  	ToyRobot.InterpretadorComandos
  	iex> comandos = ["POSICIONAR 1,2,NORTE", "MOVER", "ESQUERDA", "MOVER", "DIREITA", "MOVER", "REPORTAR"]
  	["POSICIONAR 1,2,NORTE", "MOVER", "ESQUERDA", "MOVER", "DIREITA", "MOVER", "REPORTAR"]
  	iex> comandos |> InterpretadorComandos.interpretar_lista()
  	[
  		{:posicionar, %{norte: 1, leste: 2, direcao: :norte}},
  		:mover,
  		:rotacionar_esquerda,
  		:mover,
  		:rotacionar_direita,
  		:mover,
  		:reportar
  	]
  """
  def interpretar_lista(comandos) do
    comandos |> Enum.map(&interpretar_comando/1)
  end

  defp interpretar_comando("POSICIONAR " <> posicao) do
    [norte, leste, direcao] = posicao |> String.split(",")
    to_int = &String.to_integer/1

    {:posicionar,
     %{
       norte: to_int.(norte),
       leste: to_int.(leste),
       direcao: direcao |> String.downcase() |> String.to_atom()
     }}
  end

  defp interpretar_comando("MOVER"), do: :mover
  defp interpretar_comando("ESQUERDA"), do: :rotacionar_esquerda
  defp interpretar_comando("DIREITA"), do: :rotacionar_direita
  defp interpretar_comando("REPORTAR"), do: :reportar
  defp interpretar_comando(comando_invalido), do: {:comando_invalido, "#{comando_invalido}"}
end
