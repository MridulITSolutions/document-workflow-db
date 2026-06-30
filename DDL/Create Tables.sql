CREATE SCHEMA IF NOT EXISTS docshare;

SET search_path TO docshare;

-- =====================================================
-- USER_MASTER
-- =====================================================

CREATE TABLE docshare.user_master (
    user_id             BIGSERIAL PRIMARY KEY,

    user_name           VARCHAR(100) NOT NULL,
	password            VARCHAR(200) NOT NULL,
    email               VARCHAR(150) UNIQUE NOT NULL,
    department          VARCHAR(100) NOT NULL,
	role                VARCHAR(30)  NOT NULL DEFAULT,

    manager_id          BIGINT,
    sm_id               BIGINT,
    security_id         BIGINT,

    CONSTRAINT fk_user_manager
        FOREIGN KEY (manager_id)
        REFERENCES docshare.user_master(user_id),

    CONSTRAINT fk_user_sm
        FOREIGN KEY (sm_id)
        REFERENCES docshare.user_master(user_id),

    CONSTRAINT fk_user_security
        FOREIGN KEY (security_id)
        REFERENCES docshare.user_master(user_id)
);


-- =====================================================
-- REQUEST_MASTER
-- =====================================================

CREATE TABLE docshare.request_master (

    request_id              BIGSERIAL PRIMARY KEY,

    request_name            VARCHAR(200) NOT NULL,

    requested_by_id         BIGINT NOT NULL,

    destination_name        VARCHAR(200),

    document_name           VARCHAR(255),

    document_type           VARCHAR(50),

    -- attachment_name         VARCHAR(255),

    attachment_path       VARCHAR(500),

    confidentiality         VARCHAR(30) NOT NULL,

    reason                  TEXT,

    comments                TEXT,

    status                  VARCHAR(30) NOT NULL,

    current_approver_id     BIGINT,

    created_date            TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    modified_date           TIMESTAMP DEFAULT CURRENT_TIMESTAMP,


    CONSTRAINT fk_request_user
        FOREIGN KEY(requested_by_id)
        REFERENCES docshare.user_master(user_id),

    CONSTRAINT fk_current_approver
        FOREIGN KEY(current_approver_id)
        REFERENCES docshare.user_master(user_id)

);



-- =====================================================
-- REQUEST_PROGRESS
-- =====================================================

CREATE TABLE docshare.request_progress (

    progress_id             BIGSERIAL PRIMARY KEY,

    request_id              BIGINT NOT NULL,

    stage                   VARCHAR(100) NOT NULL,

    approver_id             BIGINT,

    status                  VARCHAR(30) NOT NULL,

    comments                TEXT,

    created_date            TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    modified_date           TIMESTAMP DEFAULT CURRENT_TIMESTAMP,


    CONSTRAINT fk_progress_request
        FOREIGN KEY(request_id)
        REFERENCES docshare.request_master(request_id),

    CONSTRAINT fk_progress_approver
        FOREIGN KEY(approver_id)
        REFERENCES docshare.user_master(user_id)

);



CREATE INDEX idx_request_status
ON docshare.request_master(status);


CREATE INDEX idx_request_approver
ON docshare.request_master(current_approver_id);


CREATE INDEX idx_progress_request
ON docshare.request_progress(request_id);


CREATE INDEX idx_progress_approver
ON docshare.request_progress(approver_id);