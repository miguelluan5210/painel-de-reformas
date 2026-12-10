let
    Momento = DateTimeZone.RemoveZone(DateTimeZone.FixedUtcNow()),
    Resultado = #table(type table [Atualizado_Em_UTC = datetime], {{Momento}})
in
    Resultado
