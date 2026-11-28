# Alterações aplicadas — RGVE

- DAP passou a ser opcional no formulário, nos cards e nos PDFs.
- Cadastro de preço separado para Vale Europeu Plantas e Rony Gigante.
- Orçamentos usam o preço da marca selecionada e atualizam os valores quando a marca emissora muda.
- Campo de desconto percentual, com subtotal, valor do desconto e total líquido no orçamento e no PDF.
- Logos e fotos dos PDFs mantêm a proporção original, sem deformação.
- Fotos dos PDFs são redimensionadas e convertidas para JPEG otimizado; imagens repetidas são reutilizadas durante a geração.
- Fotos novas são redimensionadas para até 1800 px e comprimidas antes do upload ao Supabase.
- Migração SQL idempotente para atualizar o banco existente sem apagar os cadastros.
- Coluna legada `price` mantida para compatibilidade com versões anteriores.

## Antes de publicar
Se o Supabase já está em uso, execute `migracao_precos_marcas_dap.sql` no SQL Editor antes de publicar o novo `index.html`. O arquivo explica a migração e não apaga os dados existentes.
