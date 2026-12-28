# GPV Hub — V1.0.6

Portal Informativo & Treinamentos GPV Associados. Nome provisório adotado para esta entrega; pode ser alterado. Consulta pública sem cadastro. Área de administração separada, com autorização no banco.

## Atualização V1.0.2
- Guia Visto de envio de vistoria pendente, em Solução de problemas, página Visto, busca e início.
- Passos ilustrados e PDF com nome e placa ocultados nas capturas.
- Em modo demonstração não precisa de SQL. Quando Supabase estiver configurado, execute `supabase/002_visto_guia.sql` após `001_initial.sql` para publicar o guia. Não duplica o registro se executado novamente.
- A rota local do PDF é permitida especificamente; o roteamento por hash dispensa rewrite global.
- Commit sugerido: `V1.0.2 - Guia de vistoria pendente`.

## Atualização V1.0.1
- Logos fornecidos do Power CRM e Visto, com fundo transparente e cores originais preservadas.
- Cards refinados com efeitos de hover e ações independentes de consulta e acesso externo.
- Links oficiais nas páginas individuais e na página inicial.
- Atualize os arquivos na raiz do repositório existente; não crie outro projeto nem execute novamente o SQL. Não há alteração no banco ou nas variáveis de ambiente.
- Commit sugerido: `V1.0.1 - Logos e acesso as ferramentas`.

## 1. O que está nesta versão
- Interface React / TypeScript / Vite, identidade visual GPV, menu responsivo, banner baseado no mockup aprovado e microinterações CSS com preferência por movimento reduzido.
- Power CRM, Visto, treinamentos, artigos, solução de problemas, FAQ, comunicados e canais de atendimento.
- Busca local nos conteúdos carregados, insensível a acentos, e navegação por hash.
- Modo demonstração sem variáveis de ambiente. Exemplos ilustrativos, sem contatos inventados.
- Integração Supabase opcional, com leitura pública de publicações e painel administrativo de CRUD em texto simples, rascunho/publicação e links externos. A edição requer conta autorizada por RLS.
- Não inclui ainda upload de arquivos, reprodução de vídeos embutidos, estatísticas, auditoria, gestão de usuários pela interface ou progresso individual. Vídeos e documentos podem ser vinculados por URL pública aprovada.

## 2. GitHub
1. Crie um repositório privado chamado `gpv-hub` (ou outro nome).
2. Extraia o ZIP. Envie **o conteúdo da pasta** para a raiz do repositório, incluindo `package.json`, `src`, `public`, `supabase`, `.gitignore` e `.env.example`. Não envie credenciais.
3. Faça o commit inicial: `V1.0.0 - Fundacao do portal GPV`.

## 3. Teste local (opcional)
Instale Node.js 22 LTS. No terminal, dentro da pasta:
```bash
npm install
npm run dev
```
Abra a URL informada pelo Vite. Para validar produção: `npm run build` e `npm run preview`. A primeira instalação gera `package-lock.json`; recomenda-se fazer commit desse arquivo após validar.

## 4. Publicação Vercel
1. Abra a Vercel, Add New > Project, importe o repositório GitHub.
2. Framework: Vite. Root Directory: raiz do projeto. Build: `npm run build`. Output: `dist`.
3. Use um plano compatível com o uso corporativo; confirme as condições comerciais da Vercel. Não se pressupõe que Hobby seja adequado.
4. Clique Deploy. Sem variáveis Supabase o portal funciona em demonstração.

## 5. Supabase (quando for ativar conteúdo real)
1. Crie um projeto dedicado. Em SQL Editor, abra nova consulta, cole `supabase/001_initial.sql` e execute.
2. Em Authentication > Users, crie manualmente seu usuário administrativo com e-mail e senha forte; confirme o e-mail se necessário. Desabilite cadastro público no Auth (não é necessário para consulta).
3. Copie o UUID do usuário e execute no SQL Editor, substituindo o valor:
```sql
insert into public.admin_users (user_id) values ('UUID-DO-USUARIO');
```
4. Copie Project URL e chave pública anon/publishable em Project Settings/API Keys. Nunca use a service_role ou secret key no frontend.
5. Na Vercel, Settings > Environment Variables, adicione `VITE_SUPABASE_URL` e `VITE_SUPABASE_ANON_KEY`. Se testar localmente, copie `.env.example` para `.env.local` e preencha. Faça redeploy.
6. O portal passa a consultar dados reais (incluindo o guia se executar a migration 002). Abra Área administrativa no rodapé lateral, autentique-se e crie conteúdos. Marque Publicar para torná-los visíveis a qualquer visitante. Canais de atendimento podem usar tipo Canal de atendimento e URL https, tel ou mailto.

## 6. Checklist de aceite
- [ ] Build Vercel concluído sem erros e console sem erros de execução.
- [ ] Menu, cards, busca (incluindo termos com acentos) e navegação móvel funcionam.
- [ ] Visitante deslogado consulta apenas publicações.
- [ ] Administrador cria rascunho, publica, edita e exclui.
- [ ] Rascunho não aparece em janela anônima, inclusive por consulta direta à API.
- [ ] Usuário autenticado sem autorização não consegue gravar/excluir pela API.
- [ ] Publicar apenas materiais aprovados para acesso público, sem credenciais, prints com dados pessoais ou procedimentos confidenciais.

## 7. Limitações da entrega
O ambiente de criação não tinha acesso ao registro npm; portanto não foi possível instalar dependências nem executar o build, testar a interface no navegador ou validar a conexão com um projeto Supabase real. O código e os arquivos estão preparados para a primeira publicação e precisam passar pelo checklist acima. A versão usa CSS próprio em vez de Tailwind/Motion para reduzir dependências. Logo derivado do material fornecido e banner recortado do mockup aprovado.

## V1.0.3 — Central de atendimento
Contatos oficiais disponíveis na página inicial, na seção Suporte e atendimento e na busca. Os três canais são definidos em `src/support.tsx` e independem do Supabase; não é necessária migration adicional. Alterações nesses contatos nesta versão exigem atualizar o arquivo e publicar novamente. Conteúdos adicionais do tipo Canal de atendimento continuam disponíveis pelo painel administrativo quando conectado ao banco.
- SDC: (81) 99122-3928 (WhatsApp)
- SDA: (81) 97340-2195 (WhatsApp)
- Assistência 24h: 0800 111 1414, 0800 591 8357, 0800 591 8674; WhatsApp (81) 99424-5276.
Teste os links em dispositivo móvel e a cópia de números em HTTPS.

## V1.0.4 — Identidade dos canais de suporte
- Artes aprovadas SDC e SDA centralizadas nos cards, com hover suave e suporte a movimento reduzido.
- Contatos, links, conteúdo e configuração do Supabase preservados.

## V1.0.5 — Treinamento PCR-001
- Guia Power CRM: da negociação à vistoria, com oito páginas ilustradas em WebP e PDF aprovado completo.
- Disponível em Treinamentos, Power CRM, início e busca.
- Sem Supabase, funciona automaticamente. Com Supabase ativo, execute `supabase/003_power_crm_pcr001.sql` após a migration 001. A migration é idempotente e não sobrescreve edições existentes.
- Commit: `V1.0.5 - Treinamento Power CRM PCR-001`.

## V1.0.6 — Treinamento PCR-002
- Guia de propostas para veículos autopropelidos: dez etapas ilustradas, PDF integral aprovado e atalho ao SDC.
- Disponível em Power CRM, Treinamentos, início e busca global sem banco configurado.
- Com Supabase ativo, execute `supabase/004_power_crm_pcr002.sql` após a migration 001. Não altera registros existentes nem exige novas variáveis.
- O PCR-001 e o guia Visto permanecem disponíveis.
- Commit sugerido: `V1.0.6 - Treinamento Power CRM PCR-002`.
