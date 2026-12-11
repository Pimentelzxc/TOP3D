-- Execute após 001_catalog.sql. Preserva os produtos e as permissões existentes.
begin;

alter table public.top3d_catalog_products
  drop constraint if exists top3d_catalog_products_brand_check;

alter table public.top3d_catalog_products
  add constraint top3d_catalog_products_brand_check
  check (brand in ('Multfila','3D Brothers','Voolt3D','3D Prime','ELEGOO','SUNLU','Flashforge'));

commit;
