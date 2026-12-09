
CREATE TABLE IF NOT EXISTS public.usuarios (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    email VARCHAR(254) NOT NULL UNIQUE,
    senha VARCHAR(100) NOT NULL,
    tipo VARCHAR(20) NOT NULL CHECK (tipo IN ('estudante', 'organizacao'))
);

CREATE TABLE IF NOT EXISTS public.categorias (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(80) NOT NULL UNIQUE,
    descricao TEXT
);

CREATE TABLE IF NOT EXISTS public.oportunidades (
    id SERIAL PRIMARY KEY,
    titulo VARCHAR(160) NOT NULL,
    descricao TEXT NOT NULL,
    tipo VARCHAR(20) NOT NULL CHECK (tipo IN ('emprego', 'estagio', 'curso')),
    categoria_id INTEGER NOT NULL REFERENCES public.categorias(id) ON DELETE RESTRICT,
    organizacao_id INTEGER NOT NULL REFERENCES public.usuarios(id) ON DELETE RESTRICT,
    data_limite DATE NOT NULL
);

CREATE TABLE IF NOT EXISTS public.inscricoes (
    id SERIAL PRIMARY KEY,
    estudante_id INTEGER NOT NULL REFERENCES public.usuarios(id),
    oportunidade_id INTEGER NOT NULL REFERENCES public.oportunidades(id),
    data_inscricao DATE NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT inscricao_unica UNIQUE (estudante_id, oportunidade_id)
);

CREATE INDEX IF NOT EXISTS oportunidades_categoria_idx
    ON public.oportunidades(categoria_id);
CREATE INDEX IF NOT EXISTS oportunidades_organizacao_idx
    ON public.oportunidades(organizacao_id);
CREATE INDEX IF NOT EXISTS inscricoes_oportunidade_idx
    ON public.inscricoes(oportunidade_id);

INSERT INTO public.categorias (nome, descricao) VALUES
    ('Tecnologia', 'Desenvolvimento, dados, suporte e infraestrutura.'),
    ('Administração', 'Gestão, negócios e rotinas administrativas.'),
    ('Educação', 'Ensino, formação e apoio pedagógico.'),
    ('Saúde', 'Oportunidades na área de saúde e bem-estar.'),
    ('Comunicação', 'Marketing, design, conteúdo e comunicação.'),
    ('Meio Ambiente', 'Sustentabilidade e conservação.')
ON CONFLICT (nome) DO NOTHING;
