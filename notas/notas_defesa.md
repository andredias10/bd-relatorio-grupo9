# Notas para a defesa

Respostas curtas para a discussão de 10 minutos, pela numeração do relatório.
Só para estudo: isto não vai no relatório.

---

## Capítulo 2: o caso

**Porque é que a diretora clínica não dá consultas?**
É veterinária de formação, mas nesta clínica dedica-se só à gestão. Assim, cada pessoa tem uma única função (RD7) e as contas batem certo: 1 diretora + 4 veterinários + 4 enfermeiros + 3 rececionistas + 1 responsável de stock = 13.

---

## Capítulo 3: os requisitos

**Qual é a diferença entre RD, RM e RC?**
- **RD (descrição):** que dados se guardam e que regras cumprem, iguais para todos. Ex.: cada animal tem um só tutor (RD2).
- **RM (manipulação):** o que se faz com os dados: inserir, listar, calcular. Ex.: a agenda de um veterinário (RM3).
- **RC (controlo):** **quem** pode fazer o quê. Ex.: só os veterinários registam consultas (RC1).

**Uma obrigação legal pode ser requisito?**
Pode. Um requisito é o que o sistema tem de cumprir, venha do cliente ou da lei. Ex.: não apagar faturas (RC6).

**Só podem fazer o que está nos requisitos?**
Não. Os dados e as regras da clínica têm de vir de um requisito. A forma de os guardar é decisão nossa, desde que justificada: ids, tipos de dados, índices. Se faltar um dado importante, propõe-se ao cliente e, se ele aceitar, passa a ser requisito.

**Porque é a receção a gerir as raças e as espécies?**
É a receção que regista os animais, por isso é ela que acrescenta uma raça nova quando aparece (RC3). A diretora fica com as decisões de gestão: preços, funcionários, jaulas e turnos (RC5).

---

## 4.2: Entidades

**Como encontraram as entidades?**
Procurámos os substantivos nos requisitos, como foi dado nas aulas. Se tem informação própria a guardar, é entidade; se só descreve outra coisa, é atributo. O tutor é entidade, o NIF é atributo do tutor.

**Porque é que a raça e a espécie são entidades e não atributos do animal?**
Hoje a mesma raça aparece escrita de várias maneiras (Ata 3). Se fosse texto em cada animal, «Labrador» e «Lab.» contavam como raças diferentes. Como entidade, existe uma só vez e corrige-se num só sítio.

**Porque é que a marcação e a consulta são separadas?**
Há marcações sem consulta (faltas e cancelamentos) e consultas sem marcação (urgências).

**Porque é que não há entidade Vacina?**
A vacina é um tipo de medicamento (RD13). O ato de a dar ao animal é a entidade Vacinação.

**Porque é que as jaulas são entidade e a sala de cirurgia não?**
As jaulas são oito e é preciso saber em qual está cada animal. A sala é só uma: guardá-la em cada cirurgia era repetir sempre o mesmo valor. As sobreposições evitam-se com a data, a hora e a duração (RD36).

---

## 4.3: Relacionamentos

**Como os encontraram?**
Procurámos os verbos que ligam duas entidades nos requisitos. «Um tutor pode ter vários animais» (RD2) deu Tutor – possui – Animal.

### Ler os números
> **Tutor** (1,1) — possui — (0,n) **Animal**

O par junto a uma entidade diz quantas **dessa** se ligam a **uma** da outra.
- (1,1) junto ao Tutor: **um animal** tem um e um só tutor.
- (0,n) junto ao Animal: **um tutor** tem zero ou vários animais.

**O mínimo dá a participação e o máximo dá a cardinalidade.**

**Como saber o mínimo:** primeiro vê-se o que diz o requisito. Se obriga, é 1: uma fatura tem «uma ou mais linhas» (RD24), logo (1,n) junto à Linha de Fatura. Se não diz nada, pergunta-se «isto pode existir sozinho?». Uma raça pode existir sem animais, logo (0,n) junto ao Animal.

**Grau:** é o número de entidades que o relacionamento liga. Os nossos 30 são todos binários (ligam duas). Um ternário liga três, como o Fornecedor – Material – Obra da Ficha 3.

### Participação
- Mínimo **0** = opcional (parcial, P). Mínimo **1** = obrigatória (total, T).
- Vê-se no par do **outro** lado. O 1 junto ao Tutor quer dizer que o **Animal** tem de ter tutor: a participação do Animal é obrigatória. O 0 junto ao Animal quer dizer que o **Tutor** pode não ter animais: a do Tutor é opcional.

### Os três tipos
| Tipo | Exemplo |
|---|---|
| Um para muitos (1:N) | Tutor (1,1) — possui — (0,n) Animal |
| Um para um (1:1) | Marcação (0,1) — origina — (0,1) Consulta |
| Muitos para muitos (N:N) | Consulta (0,n) — prescreve — (0,n) Medicamento |

### Perguntas prováveis

**Uma raça não pode ser de várias espécies?**
Não. O **nome** pode repetir-se (há gatos Angorá e coelhos Angorá), mas são raças diferentes, cada uma com o seu identificador e a sua espécie. Os números contam registos, não nomes. Se uma raça tivesse várias espécies, deixávamos de saber a espécie do animal, porque ela só se sabe pela raça.

**E o «Sem raça definida»?**
Há um por cada espécie, para se saber sempre a espécie do animal, mesmo sem conhecer a raça.

**Porque não ligaram o animal também à espécie?**
A espécie ficava guardada em dois sítios, que se podiam contradizer: um animal registado como gato, com a raça Labrador.

**Porque é que há relacionamentos com atributos?**
Há informação que pertence à ligação e não a uma das entidades. A Marta pode ser assistente numa cirurgia e anestesista noutra: a função não é da Marta nem da cirurgia, é da participação dela **naquela** cirurgia. São três:
- **prescreve** (Consulta – Medicamento): dose, frequência, duração e quantidade;
- **participa em** (Funcionário – Cirurgia): função desempenhada;
- **usa** (Cirurgia – Lote): quantidade.

**O que é uma entidade associativa e porque a usaram na prescrição?**
É um relacionamento tratado como entidade para se poder ligar a outra. A prescrição liga a consulta ao medicamento, mas, quando a clínica dispensa o medicamento, é preciso saber de que lote saiu (RD12). Logo, a própria prescrição tem de se ligar ao Lote. É o mesmo caso do exemplo das aulas em que a habilitação de um enfermeiro num procedimento se liga também a um equipamento.

**Se a marcação já tem o animal e o veterinário, porque é que a consulta também se liga a eles?**
Porque as urgências não têm marcação (RD11). Sem essas ligações, não se sabia de que animal era a consulta nem quem a fez.

**Porque é que o Funcionário e a Cirurgia têm dois relacionamentos?**
Um diz quem é o responsável, que é obrigatório e único; o outro diz quem mais participou, que podem ser vários ou nenhum (RD27). É parecido com a liga de futebol da Ficha 3 (exercício 4), em que cada jogo tem um clube visitado e outro visitante.

**Porque é que o Medicamento e o Fornecedor não estão ligados?**
Cada lote já diz qual é o medicamento e quem o entregou (RD14). Pelos lotes sabe-se que fornecedores entregam cada medicamento (RD15). É parecido com a guia de remessa da Ficha 3 (exercício 3 c) iii), que diz quem entregou cada material.

**Porque é que a Vacinação não se liga ao Medicamento?**
O lote já diz qual é a vacina, porque cada lote é de um só medicamento (RD14, RD18). Ligar também ao Medicamento repetia informação, e as duas ligações podiam contradizer-se.

**Porque é que a Fatura só se liga à Consulta, e não à Cirurgia ou ao Internamento?**
O RD23 só pede a ligação à consulta. As cirurgias e os internamentos são cobrados como serviços, nas linhas da fatura. A limitação é que, a partir da fatura, sabe-se o serviço cobrado e o tutor, mas não se chega diretamente àquela cirurgia. Se a clínica precisasse disso, juntava-se um relacionamento entre a Cirurgia e a Fatura, igual ao da Consulta.

**Porque é que uma consulta pode ter várias faturas?**
Uma fatura com erro não se apaga, anula-se (RC6). Se for passada outra, a mesma consulta fica com duas.

---

## 4.4: Atributos

**Que tipos de atributos há?** (exemplos do Tutor e do Animal)
- **Identificador:** distingue cada ocorrência das outras. Ex.: número do animal.
- **Simples:** um só valor. Ex.: nome.
- **Composto:** divide-se em partes. Ex.: morada (rua, código postal, localidade).
- **Multivalorado:** pode ter vários valores. Ex.: telefones do tutor, alergias do animal.
- **Opcional:** pode ficar vazio. Ex.: email do tutor, microchip.
- **Derivado:** calcula-se a partir de outros dados. Ex.: valor total da fatura, a partir das linhas. O exemplo clássico é a idade, a partir da data de nascimento.

Um atributo pode ter mais do que um tipo: as alergias são multivaloradas e opcionais.

**Porque é que o tipo de dados e o tamanho já aparecem no modelo conceptual?**
Porque foi assim que foi dado nas aulas. Os slides da Aula 4 (`BD-PL2`, Fase 3) pedem, para cada atributo, o «tipo de dados e comprimento (domínio)», com o exemplo «Nome → VARCHAR(100)». O `DocumentacaoConceptual.xlsx` da Ficha 2 também tem essa coluna. No capítulo 6 voltam a aparecer no código que cria as tabelas.

**Como se sabe que atributos são obrigatórios?**
A tabela só marca os opcionais, porque são poucos. Os que não dizem nada são obrigatórios. Ex.: no tutor, só o email pode ficar vazio.

**Porque é que o identificador do animal não é o microchip?**
É único, mas nem todos os animais têm (RD3). Um identificador não pode ficar vazio.

**Porque é que o animal não tem o peso como atributo?**
O peso muda ao longo do tempo e é medido na consulta, por isso é um atributo da Consulta (RD10). Assim fica guardado o histórico, e o peso mais recente é o da última consulta. Se estivesse também no animal, a mesma informação ficava em dois sítios.

**O que é um Turno no nosso modelo?**
É um registo da escala: um funcionário, num dia, de uma hora a outra. Não é um horário fixo («manhã» ou «tarde») nem um registo do que foi feito. Precisa da data porque a escala muda todos os meses e há trocas: só assim se sabe quem está de serviço num determinado momento (RM17). É uma entidade porque cada funcionário tem muitos turnos, cada um com o seu início e fim.

**Não há dados repetidos nos turnos, se só muda o dia?**
Não. A escala é feita de novo todos os meses pela diretora (RD30) e há trocas entre colegas. Cada registo diz quem trabalha naquele dia, e isso não está em mais lado nenhum. As horas podem repetir-se, tal como há muitas consultas às 10h.

**Porque é que não há uma entidade Escala?**
A escala não tem informação própria: é o conjunto dos turnos de um mês, e o mês já se sabe pela data de cada turno. Só seria entidade se fosse preciso guardar dados sobre ela, como a data em que foi aprovada, e nenhum requisito o pede.

**Como se sabe se um turno foi cumprido?**
Não se regista. O Turno serve para planear, não para controlar presenças. Se alguém faltar, a diretora muda o funcionário nesse turno. As presenças ligam-se aos salários, que ficaram fora do âmbito (Ata 1).

**Porque é que o turno tem um número, se nenhum requisito o pede?**
É uma decisão de modelação. O início repete-se em vários turnos. O início com o funcionário já chegava para os distinguir, mas era uma chave composta e com uma data. Um número é mais simples e nunca muda. O mesmo vale para a Vacinação e o Pagamento.

**Porque é que a Linha de Fatura é uma entidade fraca?**
O número da linha recomeça em cada fatura, por isso «linha 1» sozinha não identifica nada. É preciso a fatura e o número da linha. O número da linha é a chave parcial. É o mesmo caso do quarto de hotel da Ficha 3: o quarto 101 existe em vários hotéis. Além disso, uma linha não existe sem a sua fatura (RD24).

**Porque é que o Turno não é fraco, se também depende do funcionário?**
Porque lhe demos um id que o identifica sozinho.

**Porque é que o Lote tem um id, se já tem um número?**
O número vem do fabricante, por isso dois lotes de medicamentos diferentes podem ter o mesmo.

**Porque é que o preço está no Serviço e também na Linha de Fatura?**
São valores diferentes: no Serviço está o preço de hoje, que pode mudar; na linha fica o preço que foi cobrado. Sem isso, mudar um preço alterava as faturas antigas. Com o medicamento e com o IVA é igual.

**Os preços têm IVA?**
Não. Guarda-se o preço sem IVA e a taxa em separado, porque a fatura tem de mostrar os dois (RD24). O preço com IVA calcula-se a partir deles: 30 € + 23% = 36,90 €.

**Que atributos derivados há?**
A data da próxima dose (data da vacinação + intervalo de reforço, RD33) e o valor total da fatura (soma das linhas).

**Se a data da próxima dose é derivada, porque é que a guardam?**
Porque o RD18 pede para a registar. Além disso, fica a data que foi dada ao tutor: se um dia mudarem o intervalo da vacina, as datas antigas não mudam. É a mesma ideia do preço na linha da fatura. O valor total não se guarda, porque se calcula sempre a partir das linhas.

**Porque é que o NIF é único também no Funcionário e no Fornecedor, se os requisitos não o dizem?**
É uma decisão de modelação. O NIF identifica uma só pessoa ou empresa, por isso não há dois iguais. Assim, não se regista o mesmo fornecedor duas vezes.

**A quantidade disponível de um lote não é derivada?**
Não. Parecia que se calculava: chegaram 100, gastaram-se 30, restam 70. Mas os requisitos não pedem para guardar os 100 que chegaram (RD14), e sem esse valor não há conta possível. Guarda-se logo o que resta, e desconta-se cada vez que se usa (RD31).

**Porque é que não guardam a quantidade recebida em cada lote?**
O cliente pediu para controlar o que resta (RD14), e nenhuma listagem usa a quantidade recebida. Seria uma boa melhoria futura, para detetar perdas.

**O estado da fatura não é também derivado?**
Não. «Paga» e «parcialmente paga» dependem dos pagamentos (RD35), mas «anulada» é uma decisão de uma pessoa (RC6) e não se consegue calcular. Por isso, guarda-se o estado.

---

## 4.5: Diagrama ER

**Que regras não aparecem no diagrama?**
O diagrama mostra quem se liga a quem e quantos. As regras que dependem de valores ou de datas são garantidas no MySQL, com restrições (CHECK) e triggers.
- **O responsável por uma cirurgia tem de ser veterinário (RD37):** o diagrama só diz que é um funcionário, e um rececionista também é. Era preciso ver o valor da função.
- **Um internamento ativo por jaula (RD34):** a jaula tem vários internamentos ao longo do tempo, por isso o «n» está certo. O diagrama não sabe quais são ao mesmo tempo.
- **Turnos sobrepostos (RD38):** era preciso comparar as horas dos turnos.
- **Cada linha de fatura tem um serviço ou um medicamento, nunca os dois (RD24):** os dois (0,1) dizem que cada um pode faltar, mas não que tem de haver exatamente um.

**Onde está a entidade fraca no diagrama?**
É a Linha de Fatura. Nas aulas (slide 16 da T3) usa-se retângulo e losango duplos. O brModelo não tem isso: marca-a com uma linha mais grossa, entre a Linha de Fatura e o «é composta por».

**Porque é que o (1,1) está junto do Tutor e não do Animal?** Porque seguimos a convenção das aulas: o par junto a uma entidade diz quantas ocorrências *dela* se ligam a uma da outra. No slide «A cardinalidade mínima decide o NULL» (T5), o (1,1) junto de PROCEDIMENTO lê-se «toda a consulta tem um procedimento»; o nosso (1,1) junto do Tutor lê-se «todo o animal tem um tutor». Há trabalhos e livros que põem os pares ao contrário, junto da entidade que participa. O significado é o mesmo; o que não se pode é misturar as duas.

## Vacinas: como funciona o aviso (2.3, RD33, RM4)

**Como é que o sistema sabe a data do próximo reforço?** Quando a vacina é registada, um trigger soma à data da vacina o intervalo de reforço dessa vacina (RD33). Ex.: antirrábica a 10/03/2027 + 365 dias = 09/03/2028 (um dia antes, porque 2028 é bissexto).

**E as vacinas dadas antes de o sistema existir?** Não são passadas. O animal entra na lista de avisos a partir da primeira vacina registada no sistema. Por isso os ganhos do primeiro ano são menores.

**O trigger envia a mensagem ao tutor?** Não. Um trigger só corre com INSERT, UPDATE ou DELETE, não por chegar um dia, e o MySQL não envia SMS nem emails. O sistema dá a lista de quem avisar (RM4), com o contacto do tutor, e é a equipa da clínica que o avisa (foi a enfermeira que pediu a lista, na Ata 4). O envio automático é trabalho futuro.

## Orçamento (2.3): de onde vem cada número

**São valores reais?** Não. São estimativas nossas para o caso. Só os preços do equipamento e da energia foram comparados com a Internet.

| Número | De onde vem |
|---|---|
| Servidor 1387 € | Preço aproximado; a 29/12/2026 vimos o mesmo modelo entre 1351 € e 1631 € |
| UPS 555 € | Preço aproximado; vimos a 558 € |
| Energia 140 € | Conta: 80 W x 24 h x 365 dias = 700 kWh, x 0,20 €/kWh (os 80 W são uma suposição) |
| Suporte 720 € | Suposição: 2 horas por mês a 30 € |
| 1800 reforços por ano, 1 em 4 esquecido | Suposição, para uma clínica com 2500 animais |
| Avisos recuperam 1 em 3 | Suposição prudente: 450 / 3 = 150 |
| Vacina: custa 10 €, cobra-se 30 € | Suposição, sem IVA: margem de 20 €; 150 x 20 = 3000 € |
| Fora de validade 1200 €, faturas esquecidas 1500 € | Suposição; só se conta metade como ganho (600 € e 750 €) |

**Em quanto tempo se paga?** Cerca de um ano e meio. Primeiro ano: 600 + 750 - 860 - 1942 = -1452 € (prejuízo, por causa do equipamento). Segundo ano: +3490 €, por isso os 1452 € recuperam-se em 5 meses. 12 + 5 = 17 meses. Saldo no fim do 2.º ano: 2038 €; no fim do 3.º: 5528 €.

**1500 € de faturas esquecidas não é muito?** São cerca de 125 € por mês, ou 3 a 4 faturas de 35 €, numa clínica com mais de 500 consultas por mês. São faturas que o tutor não pagou no momento e que ninguém voltou a cobrar, porque o programa não está ligado ao resto (2.2).

**Porque é que o primeiro ano não tem ganhos com vacinas?** Porque o aviso só existe depois de a vacina anterior estar no sistema, e o reforço anual é um ano depois.

## Requisitos retirados e numeração (3.2 e 3.3)

**Quantos requisitos há?** 62: 37 RD, 17 RM e 8 RC. Os números vão até RD39 e RM18 porque três foram retirados.

**Porque não acertaram os números?** O número de um requisito é fixo. Está citado nas atas, no modelo e nos anexos; mudá-lo estragava essas ligações. A 3.2 explica-o.

**Que requisitos saíram e porquê?** RD16 e RM9 (encomendas a fornecedores, pedidos na Ata 5) e RD21 (acompanhamento dos internados, pedido na Ata 4). Não eram essenciais para os problemas da clínica e aumentavam o âmbito. Em vez das encomendas, cada lote indica o fornecedor (RD14). Podem ficar como trabalho futuro.

**Porque é que o peso tem três casas decimais?** `DECIMAL(6,3)`, em kg, guarda até às gramas. A clínica atende aves: um canário pesa cerca de 20 g, e com duas casas não se distinguia 20 g de 24 g.

## Capítulo 6: SQL

**O que é o `ENGINE = InnoDB`?** O motor de armazenamento: a parte do MySQL que guarda e lê as tabelas no disco. O InnoDB é o que vem por omissão e o que garante chaves estrangeiras e transações. Sem elas, o `sp_fechar_consulta` não podia desfazer tudo quando algo falha.

**E o `DEFAULT CHARACTER SET = utf8mb4` e o `COLLATE`?** O primeiro diz que caracteres se podem guardar (acentos, ç). O segundo diz como se comparam e ordenam os textos: em `utf8mb4_unicode_ci`, "ana" e "Ana" são iguais (`ci` = não distingue maiúsculas de minúsculas).

**O que é um role e porque se usou?** Um conjunto de permissões com nome (T09). Dão-se uma vez ao papel e atribui-se o papel a cada funcionário. Se entrar um veterinário novo, basta uma linha.

**O que é um índice e porque não há mais?** É como o índice remissivo de um livro: o MySQL vai direto às linhas em vez de ler a tabela toda (T09). Ocupa espaço e torna as inserções mais lentas, por isso só se criaram para colunas usadas nas interrogações. As PK, FK e UNIQUE já têm índice.

**Porque é que o RM12 usa um intervalo de datas e não `MONTH()`?** Uma função sobre a coluna impede o uso do índice (T09).

**O que faz o `FOR UPDATE`?** Bloqueia as linhas lidas até ao fim da transação, para duas pessoas não venderem as mesmas unidades de um lote nem criarem duas faturas com o mesmo número. Não aparece nos materiais da UC.

**O que é o `SQL SECURITY DEFINER`?** O procedimento corre com as permissões de quem o criou. Assim, o veterinário fecha a consulta e emite a fatura sem ter acesso à tabela `Fatura`.

**O que é o `ACCOUNT LOCK`?** Bloqueia uma conta sem a apagar. Usou-se na do Luís, que está inativo.
