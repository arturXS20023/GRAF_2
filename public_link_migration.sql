-- Запустите этот файл в Supabase SQL Editor для уже созданного проекта.
-- Все посетители с анонимной сессией смогут редактировать любые записи расписания.
drop policy if exists "author or admin update requests" on public.requests;
drop policy if exists "all visitors update requests" on public.requests;
create policy "all visitors update requests"
 on public.requests for update to authenticated
 using (true) with check (true);
