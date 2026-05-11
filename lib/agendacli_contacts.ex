defmodule AgendacliContacts do

  defp new_id, do: :os.system_time(:millisecond)

  def add(contacts, name, company, phone, email) do
    contact = %{
      id: new_id(),
      name: name,
      company: company,
      phone: phone,
      email: email
    }
    contacts ++ [contact]
  end

  def delete(contacts, id) do
    Enum.reject(contacts, fn t -> t.id == id end)
  end

  def edit(contacts, id, mudancas) do
    Enum.map(contacts, fn t ->
      if t.id == id, do: Map.merge(t, mudancas), else: t
    end)
  end

  def show(contacts, id) do
    contact = Enum.find(contacts, fn t -> t.id == id end)

    if contact do
      IO.puts("ID: #{contact.id}")
      IO.puts("Nome: #{contact.name}")
      IO.puts("Empresa: #{contact.company}")
      IO.puts("Telefone: #{contact.phone}")
      IO.puts("Email: #{contact.email}")
    else
      IO.puts("Contato nao encontrado")
    end
  end

  def list(contacts) do
    if Enum.empty?(contacts) do
      IO.puts("(nenhum contato cadastrado)")
    else
      contacts |> Enum.each(fn t -> IO.puts("[#{t.id} - #{t.name} - #{t.company} - #{t.phone} - #{t.email}]") end)
    end
  end

  def search_by_name(contacts, name) do
    Enum.filter(contacts, fn t ->
      String.contains?(String.downcase(t.name), String.downcase(name)) end)
  end

  def search_by_phone(contacts, phone) do
    Enum.filter(contacts, fn t -> String.contains?(t.phone, phone) end)
  end

  def search_by_email(contacts, email) do
    Enum.filter(contacts, fn t ->
      String.contains?(String.downcase(t.email), String.downcase(email)) end)
  end

end
