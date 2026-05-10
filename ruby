# Modelo B2B em Ruby

# Classe Empresa
class Empresa
  attr_accessor :id, :cnpj, :razao_social, :endereco, :contato_comercial, :contratos, :pedidos

  def initialize(id, cnpj, razao_social, endereco, contato_comercial)
    @id = id
    @cnpj = cnpj
    @razao_social = razao_social
    @endereco = endereco
    @contato_comercial = contato_comercial
    @contratos = []
    @pedidos = []
  end

  def adicionar_contrato(contrato)
    @contratos << contrato
  end

  def adicionar_pedido(pedido)
    @pedidos << pedido
  end
end

# Classe Produto
class Produto
  attr_accessor :id, :nome, :categoria, :preco, :estoque

  def initialize(id, nome, categoria, preco, estoque)
    @id = id
    @nome = nome
    @categoria = categoria
    @preco = preco
    @estoque = estoque
  end
end

# Classe Pedido
class Pedido
  attr_accessor :id, :empresa, :data_pedido, :status, :itens, :pagamento

  def initialize(id, empresa, data_pedido, status)
    @id = id
    @empresa = empresa
    @data_pedido = data_pedido
    @status = status
    @itens = []
  end

  def adicionar_item(produto, quantidade)
    @itens << { produto: produto, quantidade: quantidade, total: produto.preco * quantidade }
  end

  def total_pedido
    @itens.sum { |item| item[:total] }
  end
end

# Classe Pagamento
class Pagamento
  attr_accessor :forma, :status, :data_pagamento

  def initialize(forma, status, data_pagamento)
    @forma = forma
    @status = status
    @data_pagamento = data_pagamento
  end
end

# Classe Contrato
class Contrato
  attr_accessor :id, :empresa, :desconto, :prazo_entrega, :vigencia

  def initialize(id, empresa, desconto, prazo_entrega, vigencia)
    @id = id
    @empresa = empresa
    @desconto = desconto
    @prazo_entrega = prazo_entrega
    @vigencia = vigencia
  end
end

# -------------------------------
# Exemplo de uso
# -------------------------------

empresa = Empresa.new(1, "12.345.678/0001-99", "Game Distribuidora LTDA", "Rua Central, 100", "contato@gamedist.com")

produto1 = Produto.new(1, "RPG Épico", "RPG", 150.00, 100)
produto2 = Produto.new(2, "Corrida Turbo", "Ação", 200.00, 50)

pedido = Pedido.new(1, empresa, Date.today, "aprovado")
pedido.adicionar_item(produto1, 10)
pedido.adicionar_item(produto2, 5)

pagamento = Pagamento.new("boleto", "aprovado", Date.today)
pedido.pagamento = pagamento

contrato = Contrato.new(1, empresa, 10, "15 dias", Date.new(2026, 12, 31))
empresa.adicionar_contrato(contrato)
empresa.adicionar_pedido(pedido)

puts "Empresa: #{empresa.razao_social}"
puts "Total do Pedido: R$#{pedido.total_pedido}"
puts "Forma de Pagamento: #{pedido.pagamento.forma}"
puts "Desconto Contratual: #{empresa.contratos.first.desconto}%"
