-- ATENCAO: este script apaga os dados atuais das quatro tabelas e recria
-- um conjunto ficticio para demonstracao.
BEGIN;

TRUNCATE TABLE
    public.inscricoes,
    public.oportunidades,
    public.usuarios,
    public.categorias
RESTART IDENTITY CASCADE;

INSERT INTO public.categorias (nome, descricao) VALUES
    ('Tecnologia', 'Desenvolvimento, dados, suporte e infraestrutura.'),
    ('Administracao', 'Gestao, negocios e rotinas administrativas.'),
    ('Educacao', 'Ensino, formacao e apoio pedagogico.'),
    ('Saude', 'Saude, bem-estar e servicos de cuidado.'),
    ('Comunicacao', 'Marketing, design, conteudo e comunicacao.'),
    ('Meio Ambiente', 'Sustentabilidade e conservacao ambiental.'),
    ('Financas', 'Financas, contabilidade e planejamento.'),
    ('Engenharia', 'Projetos, processos e areas de engenharia.'),
    ('Direito', 'Direito, cidadania e apoio juridico.'),
    ('Logistica', 'Transporte, estoque e cadeia de suprimentos.');

INSERT INTO public.usuarios (nome, email, senha, tipo) VALUES
    ('Ana Beatriz Lima', 'ana.lima@example.test', 'senha123', 'estudante'),
    ('Bruno Costa', 'bruno.costa@example.test', 'senha123', 'estudante'),
    ('Camila Rocha', 'camila.rocha@example.test', 'senha123', 'estudante'),
    ('Daniel Ferreira', 'daniel.ferreira@example.test', 'senha123', 'estudante'),
    ('Eduarda Martins', 'eduarda.martins@example.test', 'senha123', 'estudante'),
    ('Felipe Alves', 'felipe.alves@example.test', 'senha123', 'estudante'),
    ('Giovana Mendes', 'giovana.mendes@example.test', 'senha123', 'estudante'),
    ('Heitor Oliveira', 'heitor.oliveira@example.test', 'senha123', 'estudante'),
    ('Isabela Nunes', 'isabela.nunes@example.test', 'senha123', 'estudante'),
    ('Joao Pedro Lima', 'joao.lima@example.test', 'senha123', 'estudante'),
    ('Karla Souza', 'karla.souza@example.test', 'senha123', 'estudante'),
    ('Lucas Ribeiro', 'lucas.ribeiro@example.test', 'senha123', 'estudante'),
    ('Mariana Alves', 'mariana.alves@example.test', 'senha123', 'estudante'),
    ('Nicolas Gomes', 'nicolas.gomes@example.test', 'senha123', 'estudante'),
    ('Olivia Barros', 'olivia.barros@example.test', 'senha123', 'estudante'),
    ('Instituto Aprender', 'contato@aprender.example.test', 'senha123', 'organizacao'),
    ('Coletivo Verde', 'contato@coletivoverde.example.test', 'senha123', 'organizacao'),
    ('Tecnologia Sertao', 'contato@tecnologiasertao.example.test', 'senha123', 'organizacao'),
    ('Fundacao Novos Caminhos', 'contato@novoscaminhos.example.test', 'senha123', 'organizacao'),
    ('Clinica Bem Viver', 'contato@bemviver.example.test', 'senha123', 'organizacao');

INSERT INTO public.oportunidades
    (titulo, descricao, tipo, categoria_id, organizacao_id, data_limite)
SELECT
    dados.titulo,
    dados.descricao,
    dados.tipo,
    categoria.id,
    organizacao.id,
    CURRENT_DATE + dados.dias_ate_limite
FROM (VALUES
    ('Estagio em Desenvolvimento Web', 'Apoio em paginas e sistemas web com acompanhamento da equipe.', 'estagio', 'Tecnologia', 'Tecnologia Sertao', 45),
    ('Curso Gratuito de Logica de Programacao', 'Curso introdutorio gratuito com atividades praticas.', 'curso', 'Tecnologia', 'Instituto Aprender', 60),
    ('Assistente Administrativo', 'Apoio em documentos, planilhas e atendimento interno.', 'emprego', 'Administracao', 'Fundacao Novos Caminhos', 35),
    ('Monitoria de Matematica', 'Apoio a estudantes em atividades de matematica basica.', 'estagio', 'Educacao', 'Instituto Aprender', 40),
    ('Curso Gratuito de Primeiros Socorros', 'Formacao gratuita com conteudos introdutorios de primeiros socorros.', 'curso', 'Saude', 'Clinica Bem Viver', 50),
    ('Estagio em Producao de Conteudo', 'Criacao de textos e materiais para canais digitais.', 'estagio', 'Comunicacao', 'Fundacao Novos Caminhos', 30),
    ('Projeto de Horta Comunitaria', 'Participacao em projeto de cultivo e educacao ambiental.', 'emprego', 'Meio Ambiente', 'Coletivo Verde', 55),
    ('Curso Gratuito de Educacao Financeira', 'Curso gratuito sobre organizacao do orcamento pessoal.', 'curso', 'Financas', 'Instituto Aprender', 70),
    ('Estagio em Engenharia Civil', 'Apoio em levantamentos e acompanhamento de projetos.', 'estagio', 'Engenharia', 'Tecnologia Sertao', 42),
    ('Auxiliar de Apoio Juridico', 'Organizacao de documentos e suporte administrativo juridico.', 'emprego', 'Direito', 'Fundacao Novos Caminhos', 38),
    ('Assistente de Controle de Estoque', 'Apoio na entrada, conferencia e organizacao de materiais.', 'emprego', 'Logistica', 'Coletivo Verde', 33),
    ('Curso Gratuito de Planilhas', 'Curso gratuito de planilhas para atividades de estudo e trabalho.', 'curso', 'Administracao', 'Instituto Aprender', 65),
    ('Estagio em Analise de Dados', 'Apoio na organizacao de dados e elaboracao de relatorios.', 'estagio', 'Tecnologia', 'Tecnologia Sertao', 48),
    ('Agente de Educacao Ambiental', 'Atividades educativas sobre reciclagem e preservacao.', 'emprego', 'Meio Ambiente', 'Coletivo Verde', 52),
    ('Curso Gratuito de Comunicacao Profissional', 'Curso gratuito sobre escrita e comunicacao no trabalho.', 'curso', 'Comunicacao', 'Fundacao Novos Caminhos', 75),
    ('Estagio em Atendimento em Saude', 'Apoio ao acolhimento e a organizacao de atendimentos.', 'estagio', 'Saude', 'Clinica Bem Viver', 44),
    ('Analista Financeiro Junior', 'Apoio a conciliacao, controles e relatorios financeiros.', 'emprego', 'Financas', 'Fundacao Novos Caminhos', 36),
    ('Estagio em Logistica', 'Acompanhamento de processos de recebimento e distribuicao.', 'estagio', 'Logistica', 'Coletivo Verde', 41),
    ('Curso Gratuito de Desenho Tecnico', 'Curso gratuito introdutorio de leitura e desenho tecnico.', 'curso', 'Engenharia', 'Tecnologia Sertao', 80),
    ('Assistente de Projetos Educacionais', 'Apoio ao planejamento e a execucao de atividades educativas.', 'emprego', 'Educacao', 'Instituto Aprender', 39)
) AS dados(titulo, descricao, tipo, categoria_nome, organizacao_nome, dias_ate_limite)
JOIN public.categorias AS categoria ON categoria.nome = dados.categoria_nome
JOIN public.usuarios AS organizacao
    ON organizacao.nome = dados.organizacao_nome
   AND organizacao.tipo = 'organizacao';

INSERT INTO public.inscricoes (estudante_id, oportunidade_id)
SELECT estudante.id, oportunidade.id
FROM (VALUES
    ('ana.lima@example.test', 'Estagio em Desenvolvimento Web'),
    ('bruno.costa@example.test', 'Curso Gratuito de Logica de Programacao'),
    ('camila.rocha@example.test', 'Assistente Administrativo'),
    ('daniel.ferreira@example.test', 'Monitoria de Matematica'),
    ('eduarda.martins@example.test', 'Curso Gratuito de Primeiros Socorros'),
    ('felipe.alves@example.test', 'Estagio em Producao de Conteudo'),
    ('giovana.mendes@example.test', 'Projeto de Horta Comunitaria'),
    ('heitor.oliveira@example.test', 'Curso Gratuito de Educacao Financeira'),
    ('isabela.nunes@example.test', 'Estagio em Engenharia Civil'),
    ('joao.lima@example.test', 'Auxiliar de Apoio Juridico'),
    ('karla.souza@example.test', 'Assistente de Controle de Estoque'),
    ('lucas.ribeiro@example.test', 'Curso Gratuito de Planilhas'),
    ('mariana.alves@example.test', 'Estagio em Analise de Dados'),
    ('nicolas.gomes@example.test', 'Agente de Educacao Ambiental'),
    ('olivia.barros@example.test', 'Curso Gratuito de Comunicacao Profissional'),
    ('ana.lima@example.test', 'Estagio em Atendimento em Saude'),
    ('bruno.costa@example.test', 'Analista Financeiro Junior'),
    ('camila.rocha@example.test', 'Estagio em Logistica'),
    ('daniel.ferreira@example.test', 'Curso Gratuito de Desenho Tecnico'),
    ('eduarda.martins@example.test', 'Assistente de Projetos Educacionais'),
    ('felipe.alves@example.test', 'Estagio em Desenvolvimento Web'),
    ('giovana.mendes@example.test', 'Assistente Administrativo'),
    ('heitor.oliveira@example.test', 'Estagio em Analise de Dados'),
    ('isabela.nunes@example.test', 'Curso Gratuito de Planilhas'),
    ('joao.lima@example.test', 'Agente de Educacao Ambiental')
) AS dados(email_estudante, titulo_oportunidade)
JOIN public.usuarios AS estudante
    ON estudante.email = dados.email_estudante
   AND estudante.tipo = 'estudante'
JOIN public.oportunidades AS oportunidade
    ON oportunidade.titulo = dados.titulo_oportunidade;

COMMIT;
