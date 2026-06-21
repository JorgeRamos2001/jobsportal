CREATE TABLE roles
(
    role_id   UUID PRIMARY KEY,
    role_name VARCHAR(25) NOT NULL UNIQUE,
    CONSTRAINT CHK_role_name CHECK (role_name IN ('ADMIN', 'COMPANY', 'CANDIDATE'))
);

CREATE TABLE users
(
    user_id    UUID PRIMARY KEY,
    role_id    UUID REFERENCES roles (role_id) NOT NULL,
    email      VARCHAR(255)                    NOT NULL UNIQUE,
    password   VARCHAR(255)                    NOT NULL,
    state      VARCHAR(25)                     NOT NULL DEFAULT 'ACTIVE',
    last_login TIMESTAMP,
    updated_at TIMESTAMP                                DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP                                DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT CHK_state CHECK (state IN ('ACTIVE', 'INACTIVE', 'SUSPENDED'))
);

CREATE TABLE admins
(
    admin_id        UUID PRIMARY KEY,
    user_id         UUID REFERENCES users (user_id) NOT NULL,
    first_name      VARCHAR(50)                     NOT NULL,
    last_name       VARCHAR(50)                     NOT NULL,
    telephone       VARCHAR(25)                     NOT NULL,
    document_type   VARCHAR(25)                     NOT NULL,
    document_number VARCHAR(25)                     NOT NULL UNIQUE,
    country         VARCHAR(25)                     NOT NULL,
    city            VARCHAR(25)                     NOT NULL,
    url_avatar      VARCHAR(255),
    url_banner      VARCHAR(255),
    updated_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT CHK_document_type CHECK (document_type IN ('CC', 'CE', 'TI', 'PASAPORTE'))
);

CREATE TABLE companies
(
    company_id      UUID PRIMARY KEY,
    user_id         UUID REFERENCES users (user_id) NOT NULL,
    company_name    VARCHAR(255)                    NOT NULL,
    description     TEXT                            NOT NULL,
    industry        VARCHAR(25)                     NOT NULL,
    foundation_year INT                             NOT NULL,
    company_size    INT                             NOT NULL,
    telephone       VARCHAR(25)                     NOT NULL,
    country         VARCHAR(25)                     NOT NULL,
    city            VARCHAR(25)                     NOT NULL,
    url_logo        VARCHAR(255),
    url_banner      VARCHAR(255),
    url_website     VARCHAR(255),
    updated_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_follows
(
    company_follow_id UUID PRIMARY KEY,
    company_id        UUID REFERENCES companies (company_id) NOT NULL,
    user_id           UUID REFERENCES users (user_id)        NOT NULL,
    CONSTRAINT UNQ_company_follow UNIQUE (company_id, user_id)
);

CREATE TABLE company_reviews
(
    company_review_id UUID PRIMARY KEY,
    company_id        UUID REFERENCES companies (company_id) NOT NULL,
    user_id           UUID REFERENCES users (user_id)        NOT NULL,
    review            TEXT                                   NOT NULL,
    rating            INT                                    NOT NULL,
    updated_at        TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at        TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT CHK_rating CHECK (rating BETWEEN 1 AND 5)
);

CREATE TABLE candidates
(
    candidate_id  UUID PRIMARY KEY,
    user_id       UUID REFERENCES users (user_id) NOT NULL,
    first_name    VARCHAR(50)                     NOT NULL,
    last_name     VARCHAR(50)                     NOT NULL,
    biography     TEXT,
    telephone     VARCHAR(25)                     NOT NULL,
    country       VARCHAR(25)                     NOT NULL,
    city          VARCHAR(25)                     NOT NULL,
    url_avatar    VARCHAR(255),
    url_banner    VARCHAR(255),
    url_linkedin  VARCHAR(255),
    url_github    VARCHAR(255),
    url_portfolio VARCHAR(255),
    url_cv        VARCHAR(255),
    updated_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE candidate_experiences
(

    candidate_experience_id UUID PRIMARY KEY,
    candidate_id            UUID REFERENCES candidates (candidate_id) NOT NULL,
    company_name            VARCHAR(255)                              NOT NULL,
    job                     VARCHAR(255)                              NOT NULL,
    job_description         TEXT                                      NOT NULL,
    start_month             INT                                       NOT NULL,
    start_year              INT                                       NOT NULL,
    end_month               INT,
    end_year                INT,
    current_job             BOOLEAN                                   NOT NULL DEFAULT FALSE
);

CREATE TABLE candidate_educations
(
    candidate_education_id UUID PRIMARY KEY,
    candidate_id           UUID REFERENCES candidates (candidate_id) NOT NULL,
    institution_name       VARCHAR(255)                              NOT NULL,
    degree                 VARCHAR(255)                              NOT NULL,
    start_month            INT                                       NOT NULL,
    start_year             INT                                       NOT NULL,
    end_month              INT,
    end_year               INT,
    current_education      BOOLEAN                                   NOT NULL DEFAULT FALSE
);

CREATE TABLE skills
(
    skill_id   UUID PRIMARY KEY,
    skill_name VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE candidate_skills
(
    candidate_skill_id UUID PRIMARY KEY,
    candidate_id       UUID REFERENCES candidates (candidate_id) NOT NULL,
    skill_id           UUID REFERENCES skills (skill_id)         NOT NULL,
    CONSTRAINT UNQ_candidate_skill UNIQUE (candidate_id, skill_id)
);

CREATE TABLE jobs
(
    job_id        UUID PRIMARY KEY,
    company_id    UUID REFERENCES companies (company_id) NOT NULL,
    title         VARCHAR(255)                           NOT NULL,
    description   TEXT                                   NOT NULL,
    contract_type VARCHAR(25)                            NOT NULL,
    modality      VARCHAR(25)                            NOT NULL,
    country       VARCHAR(25),
    city          VARCHAR(25),
    salary_min    INT,
    salary_max    INT,
    vacancies     INT                                    NOT NULL,
    state         VARCHAR(25)                            NOT NULL,
    updated_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT CHK_state CHECK (state IN ('ACTIVE', 'INACTIVE', 'CLOSED'))
);

CREATE INDEX IDX_job_state ON jobs (state);
CREATE INDEX IDX_job_country ON jobs (country);
CREATE INDEX IDX_job_city ON jobs (city);

CREATE TABLE job_skills
(
    job_skill_id UUID PRIMARY KEY,
    job_id       UUID REFERENCES jobs (job_id)     NOT NULL,
    skill_id     UUID REFERENCES skills (skill_id) NOT NULL,
    CONSTRAINT UNQ_job_skill UNIQUE (job_id, skill_id)
);

CREATE TABLE job_applications
(
    job_application_id UUID PRIMARY KEY,
    job_id             UUID REFERENCES jobs (job_id)             NOT NULL,
    candidate_id       UUID REFERENCES candidates (candidate_id) NOT NULL,
    state              VARCHAR(25)                               NOT NULL,
    updated_at         TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at         TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IDX_job_application_state ON job_applications (state);

CREATE TABLE forum_post
(
    forum_post_id UUID PRIMARY KEY,
    user_id       UUID REFERENCES users (user_id) NOT NULL,
    title         VARCHAR(255)                    NOT NULL,
    content       TEXT                            NOT NULL,
    state         VARCHAR(25)                     NOT NULL,
    updated_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE forum_vote
(
    forum_vote_id UUID PRIMARY KEY,
    user_id       UUID REFERENCES users (user_id)            NOT NULL,
    post_id       UUID REFERENCES forum_post (forum_post_id) NOT NULL,
    vote          INT                                        NOT NULL,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT CHK_vote CHECK (vote IN (1, -1)),
    CONSTRAINT UNQ_forum_vote UNIQUE (user_id, post_id)
);

CREATE TABLE forum_report
(
    forum_report_id UUID PRIMARY KEY,
    user_id         UUID REFERENCES users (user_id)            NOT NULL,
    post_id         UUID REFERENCES forum_post (forum_post_id) NOT NULL,
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT UNQ_forum_report UNIQUE (user_id, post_id)
);

CREATE TABLE forum_comment
(
    forum_comment_id UUID PRIMARY KEY,
    user_id          UUID REFERENCES users (user_id)            NOT NULL,
    post_id          UUID REFERENCES forum_post (forum_post_id) NOT NULL,
    content          TEXT                                       NOT NULL,
    created_at       TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE resource
(
    resource_id UUID PRIMARY KEY,
    admin_id    UUID REFERENCES admins (admin_id) NOT NULL,
    category    VARCHAR(255)                      NOT NULL,
    title       VARCHAR(255)                      NOT NULL,
    content     TEXT                              NOT NULL,
    updated_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE refresh_tokens
(
    refresh_token_id UUID PRIMARY KEY                NOT NULL,
    user_id          UUID REFERENCES users (user_id) NOT NULL,
    token_hash       VARCHAR(255)                    NOT NULL UNIQUE,
    device_info      VARCHAR(255),
    ip_address       VARCHAR(45),
    expires_at       TIMESTAMP                       NOT NULL,
    revoked          BOOLEAN                         NOT NULL DEFAULT FALSE,
    replaced_by      UUID REFERENCES refresh_tokens (refresh_token_id),
    created_at       TIMESTAMP                                DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IDX_refresh_token_user ON refresh_tokens (user_id);
CREATE INDEX IDX_refresh_token_hash ON refresh_tokens (token_hash);

CREATE TABLE notifications
(
    notification_id UUID PRIMARY KEY,
    user_id          UUID REFERENCES users (user_id) NOT NULL,
    type             VARCHAR(50)  NOT NULL,
    title            VARCHAR(255) NOT NULL,
    message          TEXT         NOT NULL,
    reference_id     UUID,
    is_read          BOOLEAN   NOT NULL DEFAULT FALSE,
    email_sent       BOOLEAN   NOT NULL DEFAULT FALSE,
    created_at       TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IDX_notification_user ON notifications (user_id);
CREATE INDEX IDX_notification_unread ON notifications (user_id, is_read);