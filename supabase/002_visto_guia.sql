-- Execute após 001_initial.sql. Não altera conteúdos existentes.
begin;
insert into public.contents (id,title,description,body,tool,kind,published,url) values ('eaab7e5f-57bb-43d9-bc7b-6f6d2d096c3a','Visto: como enviar uma vistoria que não foi enviada (Associado)','Veja como enviar uma vistoria pendente pelo aplicativo Visto.','1. Na tela principal do aplicativo, selecione “Realizar Vistoria”.

2. Caso existam vistorias pendentes, o indicativo aparecerá no topo da tela, na aba “Enviar”.

3. Localize a vistoria pendente e toque no botão “Enviar”.

4. Aguarde a conclusão do envio dos arquivos.

5. Confira a mensagem “Vistoria enviada com sucesso”. A vistoria foi enviada para a associação.','Visto','Solução de problemas',true,'/materiais/visto/vistoria-pendente.pdf') on conflict (id) do nothing;
commit;
