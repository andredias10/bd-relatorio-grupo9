# Relacionamentos para o ER (brModelo), 28/12/2026

> Nomes e números iguais aos da Tabela 4.2 do relatório (acertados a 29/12/2026).

Cardinalidades como se põem no brModelo: o par junto a uma entidade diz quantas ocorrências dela se ligam a UMA da outra.
Ex.: Tutor (1,1) possui (0,n) Animal = cada animal tem um tutor; um tutor pode ter vários animais.

| N.º | Entidade A | Relacionamento | Entidade B | Origem | Atributos / nota |
|---|---|---|---|---|---|
| 1 | Tutor (1,1) | possui | (0,n) Animal | RD2 | |
| 2 | Raça (1,1) | classifica | (0,n) Animal | RD4 | |
| 3 | Espécie (1,1) | agrupa | (0,n) Raça | RD4 | |
| 4 | Funcionário (1,1) | cumpre | (0,n) Turno | RD30 | |
| 5 | Animal (1,1) | tem | (0,n) Marcação | RD9 | |
| 6 | Funcionário (1,1) | atende | (0,n) Marcação | RD9 | veterinário |
| 7 | Marcação (0,1) | origina | (0,1) Consulta | RD11 | urgências sem marcação |
| 8 | Animal (1,1) | vai a | (0,n) Consulta | RD11 | |
| 9 | Funcionário (1,1) | realiza | (0,n) Consulta | RD11 | veterinário |
| 10 | Consulta (0,n) | prescreve | (0,n) Medicamento | RD12 | dose, frequência, duração, quantidade (opcional); entidade associativa Prescrição |
| 11 | Lote (0,1) | dispensa | (0,n) Prescrição | RD12 | só se dispensada na clínica |
| 12 | Medicamento (1,1) | divide-se em | (0,n) Lote | RD14 | |
| 13 | Fornecedor (1,1) | entrega | (0,n) Lote | RD14 | |
| 14 | Animal (1,1) | recebe | (0,n) Vacinação | RD18 | |
| 15 | Lote (1,1) | é usado em | (0,n) Vacinação | RD18 | a vacina sabe-se pelo lote |
| 16 | Funcionário (1,1) | administra | (0,n) Vacinação | RD18 | veterinário ou enfermeiro |
| 17 | Animal (1,1) | fica em | (0,n) Internamento | RD19 | |
| 18 | Jaula (1,1) | acolhe | (0,n) Internamento | RD19 | |
| 19 | Funcionário (1,1) | supervisiona | (0,n) Internamento | RD19 | veterinário |
| 20 | Cirurgia (0,1) | leva a | (0,1) Internamento | RD29 | |
| 21 | Animal (1,1) | é submetido a | (0,n) Cirurgia | RD26 | |
| 22 | Funcionário (1,1) | é responsável por | (0,n) Cirurgia | RD27 | veterinário |
| 23 | Funcionário (0,n) | participa em | (0,n) Cirurgia | RD27 | função desempenhada |
| 24 | Cirurgia (0,n) | usa | (0,n) Lote | RD28 | quantidade |
| 25 | Fatura (0,n) | é emitida a | (1,1) Tutor | RD23 | |
| 26 | Fatura (1,1) | é composta por | (1,n) Linha de Fatura | RD24 | |
| 27 | Serviço (0,1) | é cobrado em | (0,n) Linha de Fatura | RD24 | cada linha: serviço OU medicamento |
| 28 | Medicamento (0,1) | é vendido em | (0,n) Linha de Fatura | RD24 | idem |
| 29 | Fatura (1,1) | é paga por | (0,n) Pagamento | RD25 | |
| 30 | Consulta (0,1) | gera | (0,n) Fatura | RD23, RC6 | nem todas as faturas vêm de consultas; mudado de (0,1) para (0,n) a 29/12: uma fatura anulada pode ser substituída por outra da mesma consulta |

**Atributo a não esquecer:** «taxa de IVA» em Serviço e em Medicamento, além da Linha de Fatura (origem RD24, RM18).
