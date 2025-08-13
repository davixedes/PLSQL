

CREATE VIEW view_pedidos_clientes AS
    SELECT
        nom_cliente,
        COUNT(b.cod_pedido) as QTD_PEDIDO
    FROM
        pf1788.cliente a
        LEFT JOIN pf1788.pedido b ON ( a.cod_cliente = b.cod_cliente )
    GROUP BY
        nom_cliente;
    order by QTD_PEDIDO;

select * from view_pedidos_clientes
