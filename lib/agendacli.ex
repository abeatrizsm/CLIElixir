defmodule Agendacli do

  def main(_args) do
    IO.puts("""
    == Agenda de contatos ======================

      - Comandos:
        * add <nome> <company> <phone> <email>
        * edit <id> <nome> <company> <phone> <email>
        * del <id>
        * show <id>
        * list
        * search <nome, telefone ou email >
        * exit

    """)

    contacts = AgendacliStore.load()
    loop(contacts)
  end

  def loop(contacts) do
    input = IO.gets("agenda> ") |> String.trim()

    case parse(input) do

      {:add, name, company, phone, email} ->
        updated = AgendacliContacts.add(contacts, name, company, phone, email)
        AgendacliStore.save(updated)

        IO.puts("Contato \"#{name}\" adicionado.")
        loop(updated)

      {:del, id} ->
        updated = AgendacliContacts.delete(contacts, id)
        AgendacliStore.save(updated)

        IO.puts("Contato ##{id} removido.")
        loop(updated)

      {:show, id} ->
        IO.puts("----------- Contato -----------")
        AgendacliContacts.show(contacts, id)
        IO.puts("-------------------------------")

        loop(contacts)

      :list ->
        IO.puts("----------- Contatos -----------")
        AgendacliContacts.list(contacts)
        IO.puts("--------------------------------")
        loop(contacts)

      {:search, name} ->
        result = AgendacliContacts.search_by_name(contacts, name)

        IO.puts("----------- Busca -----------")
        AgendacliContacts.list(result)
        IO.puts("-----------------------------")

        loop(contacts)

      :exit ->
        IO.puts("Até mais!")

      :unknown ->
        IO.puts("Comando inválido")
        loop(contacts)

    end
  end

  defp parse("add " <> rest) do
    [name, company, phone, email] = String.split(rest, " ")
    {:add, name, company, phone, email}
  end

  defp parse("del " <> id), do: {:del, parse_id(id)}

  defp parse("show " <> id), do: {:show, parse_id(id)}

  defp parse("search " <> name), do: {:search, String.trim(name)}

  defp parse("list"), do: :list

  defp parse("exit"), do: :exit

  defp parse(_), do: :unknown

  defp parse_id(str) do
    str |> String.trim() |> String.to_integer()
  end

end

Agendacli.main([])
