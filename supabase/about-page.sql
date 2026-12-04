-- 關於我們頁面。在 Supabase SQL Editor 執行一次。
-- 讓訪客可以讀取關於我們的文字與老師卡片，其他設定（例如通知信箱）仍然只有後台看得到。
-- 並允許關於我們使用自己的輪播照片，跟主頁輪播分開。

drop policy if exists "Public can read about page" on public.site_settings;
create policy "Public can read about page" on public.site_settings
for select using (key in ('about_title', 'about_kicker', 'about_body', 'about_teachers'));

grant select on public.site_settings to anon;

alter table public.site_photos drop constraint if exists site_photos_placement_check;
alter table public.site_photos add constraint site_photos_placement_check
  check (placement in ('slideshow', 'about-slideshow', 'about-large', 'about-small'));
