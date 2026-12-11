-- Execute após 001_initial.sql; preserva alterações existentes.
begin;
insert into public.contents (id,title,description,body,tool,kind,published,url) values ('b1633379-3020-4b51-b2cf-87d54bc8af01','Power CRM: da negociação à vistoria (PCR-001)','Aprenda a cadastrar uma negociação, selecionar o plano, liberar a vistoria e completar os dados e documentos do associado.','1. Clique em “Nova negociação”, selecione a cooperativa do seu regional, informe os dados de contato e do veículo, preencha a origem do lead e clique em “Adicionar negociação”.

2. Preencha obrigatoriamente marca, modelo, ano modelo, cidade de circulação e estado de circulação para o Power CRM apresentar os planos. Quanto mais informações preencher, mais completo será o cadastro.

3. Consulte os planos disponíveis, apresente as opções ao cliente e marque o plano escolhido. Os valores da captura são apenas exemplos.

4. Localize “Aceite de cotação” e clique em “Aceitar” para confirmar o aceite do cliente.

5. Acesse a aba “Vistoria”, clique em “Liberar vistoria” e marque “Ainda não sei o local” e “Ainda não sei a data”. As caixas aparecem na etapa seguinte, não exibida na captura.

6. Copie o código e o link da vistoria e envie ambos ao cliente para realizar a vistoria pelo aplicativo Visto.

7. Na aba “Contato”, complete os dados pessoais, informações dos documentos, telefones e e-mail. Confira os dados com os documentos apresentados.

8. Na aba “Contato”, role até “Anexos” e envie CNH ou documento de identificação com foto, CRLV e comprovante de residência. Limite informado na tela: 10 arquivos, de até 6 MB cada.','Power CRM','Treinamento',true,'/materiais/power-crm/pcr-001.pdf') on conflict (id) do nothing;
commit;
