-- Primeiramente queremos fazer o projeto logico do nosso trabalho 


Cliente(|id_cliente|,nome,email);
Telefone(|id_cliente|,|Telefone|);

-- restrição de integridade
Telefone[id_cliente]->(p) Cliente[id_cliente]


-- 
Pedido(|id_pedido|,data_pedido,Status,id_cliente);
Pedido[id_cliente] -> (b) Cliente[id_cliente];

Contem(|id_pedido|,|id_produto|,quantidade);

Contem[id_pedido] -> (b) Pedido[id_pedido];

Produto(|id_produto|, preco, nome,id_categoria);

Contem[id_produto] -> (p) Produto[id_produto];


Produto(id_categoria) ->(b) Categoria(id_categoria);

CAtegoria(|id_categoria|,nome , descricao);




\




