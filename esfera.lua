function volumen_esfera(radio)
    -- Fórmula: V = (4/3) * π * r^3
    local pi = math.pi
    return (4/3) * pi * radio^3
end

-- Ejemplo de uso:
-- print(volumen_esfera(5))