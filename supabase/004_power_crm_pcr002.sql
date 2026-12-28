-- Execute após 001_initial.sql; não sobrescreve conteúdos existentes.
begin;
insert into public.contents (id,title,description,body,tool,kind,published,url) values ('790c77cc-fa22-4bdb-93ee-e2687c07d6f2','Power CRM: propostas para veículos autopropelidos (PCR-002)','Aprenda a criar uma proposta pela Tabela Dinâmica, preencher os dados do veículo, selecionar o plano e enviar a cotação ao cliente em PDF.','1. Adicione uma nova negociação
Clique em “Nova negociação”, selecione a cooperativa do seu regional e informe nome, celular, estado, cidade e origem do lead. Clique em “Adicionar negociação”. Não preencha os dados do veículo nessa tela: eles serão informados no módulo de proposta.

2. Acesse a aba Proposta
Abra a negociação criada e clique na aba “Proposta”, no menu superior.

3. Crie uma proposta
Na aba Proposta, clique em “Criar proposta”.

4. Selecione Tabela Dinâmica
Na janela “Nova Proposta”, selecione “Tabela Dinâmica” no campo “Tipo de Proposta”.

5. Selecione o modelo
No campo “Modelo de Proposta”, selecione “Motocicletas (Autopropelido)”.

6. Identifique e crie a proposta
Informe o nome do cliente no campo “Nome da Proposta”. Confira o tipo e o modelo selecionados e clique em “Criar”.

7. Preencha os campos personalizados
Preencha marca, modelo, estado e cidade de circulação, documento, contato e e-mail. No campo “Valor FIPE”, informe o valor de mercado com base na nota fiscal ou em pesquisa de mercado. Informe o chassi se houver; caso contrário, deixe em branco, pois é opcional. Clique em “Salvar”.

8. Selecione o plano e gere o link
Confira adesão, mensalidade, cota de participação e detalhes. Selecione o plano e clique em “Gerar link”. Os valores da captura são ilustrativos e podem variar.

9. Configure o formato da proposta
Selecione “Plano Motocicletas (Autopropelidos)”, formato “PDF” e “Aparência padrão - Motocicleta Elétrica”. Confira e clique em “Gerar Link”.

10. Envie a proposta ao cliente
Em “Links gerados”, localize a proposta e clique em “Enviar”. Use “Abrir link” para visualizar, “Copiar” para compartilhar o link ou “WhatsApp” para encaminhar ao cliente. Confira a proposta antes do envio.','Power CRM','Treinamento',true,'/materiais/power-crm/pcr-002/pcr-002.pdf') on conflict (id) do nothing;
commit;
