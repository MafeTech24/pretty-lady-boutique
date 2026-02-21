
-- Insert default variants for products that don't have any
DO $$
DECLARE
  product_record RECORD;
BEGIN
  FOR product_record IN SELECT id FROM public.products LOOP
    -- Check if variants exist
    IF NOT EXISTS (SELECT 1 FROM public.product_variants WHERE product_id = product_record.id) THEN
      
      -- Insert Small Black
      INSERT INTO public.product_variants (product_id, size, color, color_hex, stock, price_modifier)
      VALUES (product_record.id, 'S', 'Negro', '#000000', 10, 0);

      -- Insert Medium Black
      INSERT INTO public.product_variants (product_id, size, color, color_hex, stock, price_modifier)
      VALUES (product_record.id, 'M', 'Negro', '#000000', 15, 0);

      -- Insert Large Black
      INSERT INTO public.product_variants (product_id, size, color, color_hex, stock, price_modifier)
      VALUES (product_record.id, 'L', 'Negro', '#000000', 5, 0);

      -- Insert Small White
      INSERT INTO public.product_variants (product_id, size, color, color_hex, stock, price_modifier)
      VALUES (product_record.id, 'S', 'Blanco', '#FFFFFF', 10, 0);

       -- Insert Medium White
      INSERT INTO public.product_variants (product_id, size, color, color_hex, stock, price_modifier)
      VALUES (product_record.id, 'M', 'Blanco', '#FFFFFF', 8, 0);

    END IF;
  END LOOP;
END $$;
