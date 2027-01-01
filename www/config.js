/* ============================================================
   Configuração da sincronização (Supabase) — MR Construção
   ------------------------------------------------------------
   Preencha os dois valores abaixo quando o projeto Supabase
   for criado (painel do Supabase → Project Settings → API):

   - MR_SUPABASE_URL: a "Project URL"
     (ex.: https://abcdefgh.supabase.co)
   - MR_SUPABASE_ANON_KEY: a chave "anon" / "publishable"

   A chave anon/publishable é PÚBLICA por natureza: ela pode
   ficar dentro do app porque quem protege os dados são as
   regras de segurança (RLS) criadas pelo supabase-setup.sql —
   cada usuário logado só enxerga a própria linha da tabela.

   ⚠️ NUNCA coloque aqui a chave "service_role" / "secret",
   nem a senha do banco de dados. Essas são secretas, ignoram
   as regras de segurança e não devem ser compartilhadas
   com ninguém, nem com o Scooby.

   Enquanto os valores estiverem vazios, o app funciona só
   neste aparelho, sem sincronizar.
   ============================================================ */
window.MR_SUPABASE_URL = 'https://zqsztzkudrtkfmwioxge.supabase.co';
window.MR_SUPABASE_ANON_KEY = 'sb_publishable_HjMRl3ufjU6_zH9OMNOUsQ_amjGZcpv';
