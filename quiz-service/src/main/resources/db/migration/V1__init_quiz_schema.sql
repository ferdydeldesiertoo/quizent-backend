-- V1__init_quiz_schema.sql

CREATE TABLE quizzes (
                         id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
                         title VARCHAR(255) NOT NULL,
                         description TEXT,
                         author_id VARCHAR(255) NOT NULL, -- Referencia flexible (sin FK física a un microservicio de Usuarios)
                         created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
                         updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE questions (
                           id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
                           quiz_id UUID NOT NULL,
                           text TEXT NOT NULL,
                           time_limit_seconds INTEGER NOT NULL DEFAULT 20,
                           points_multiplier NUMERIC(3, 1) NOT NULL DEFAULT 1.0,
                           created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
                           CONSTRAINT fk_question_quiz FOREIGN KEY (quiz_id) REFERENCES quizzes(id) ON DELETE CASCADE
);

CREATE TABLE options (
                         id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
                         question_id UUID NOT NULL,
                         text VARCHAR(255) NOT NULL,
                         is_correct BOOLEAN NOT NULL DEFAULT FALSE,
                         created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
                         CONSTRAINT fk_option_question FOREIGN KEY (question_id) REFERENCES questions(id) ON DELETE CASCADE
);

-- Práctica Senior: Crear índices en las llaves foráneas.
-- PostgreSQL NO indexa las FKs por defecto. Sin esto, un DELETE o un SELECT complejo tumbaría el rendimiento.
CREATE INDEX idx_questions_quiz_id ON questions(quiz_id);
CREATE INDEX idx_options_question_id ON options(question_id);