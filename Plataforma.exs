defmodule Plataforma do

  def validar_acceso(_nombre, edad, credenciales_validas, intentos_fallidos) do

    unless credenciales_validas do
      {:error, "Acceso denegado: credenciales inválidas"}

    else
      if edad < 18 do
        {:error, "Acceso restringido: usuario menor de edad"}

      else
        if intentos_fallidos >= 3 do
          {:error, "Cuenta bloqueada: demasiados intentos fallidos"}

        else
          {:ok, "Acceso concedido"}
        end
      end
    end
  end

end

nombre = IO.gets("Ingrese su nombre: ") |> String.trim()

edad =
  IO.gets("Ingrese su edad: ")
  |> String.trim()
  |> String.to_integer()

credenciales_input =
  IO.gets("¿Posee credenciales válidas? (true/false): ")
  |> String.trim()

credenciales_validas =
  if credenciales_input == "true" do
    true
  else
    false
  end

intentos_fallidos =
  IO.gets("Número de intentos fallidos: ")
  |> String.trim()
  |> String.to_integer()

resultado = Plataforma.validar_acceso(nombre, edad, credenciales_validas, intentos_fallidos)

IO.inspect(resultado)
