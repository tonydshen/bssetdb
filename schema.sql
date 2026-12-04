USE stocks20260416;

CREATE TABLE companies (
    cik           VARCHAR(20)       NOT NULL,
    ticker        VARCHAR(20)       NOT NULL,
    title         VARCHAR(500)      NOT NULL,
    sic           SMALLINT UNSIGNED NOT NULL,
    division_code CHAR(1)           NOT NULL,
    major_group   TINYINT UNSIGNED  NOT NULL,
    updated_at    DATETIME          NOT NULL
                  DEFAULT CURRENT_TIMESTAMP
                  ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (cik),
    INDEX idx_ticker       (ticker),
    INDEX idx_div_maj      (division_code, major_group)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE price_history (
    ticker      VARCHAR(20)    NOT NULL,
    price_date  DATE           NOT NULL,
    close_price DECIMAL(14,4)  NOT NULL,
    PRIMARY KEY (ticker, price_date),
    INDEX idx_date (price_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE market_caps (
    ticker      VARCHAR(20) NOT NULL,
    market_cap  BIGINT,
    fetched_at  DATETIME    NOT NULL,
    PRIMARY KEY (ticker)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE performers (
    division_code  CHAR(1)              NOT NULL,
    major_group    TINYINT UNSIGNED     NOT NULL,
    period         VARCHAR(10)          NOT NULL,
    performer_type ENUM('best','worst') NOT NULL,
    rank_pos       TINYINT UNSIGNED     NOT NULL,
    ticker         VARCHAR(20)          NOT NULL,
    title          VARCHAR(500),
    cik            VARCHAR(20),
    return_pct     DECIMAL(10,4),
    market_cap     BIGINT,
    computed_at    DATETIME             NOT NULL,
    PRIMARY KEY (division_code, major_group, period,
                 performer_type, rank_pos)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE sync_log (
    id               INT AUTO_INCREMENT PRIMARY KEY,
    sync_type        VARCHAR(50)                        NOT NULL,
    started_at       DATETIME                           NOT NULL,
    completed_at     DATETIME,
    status           ENUM('running','success','error')  NOT NULL DEFAULT 'running',
    tickers_processed INT                               DEFAULT 0,
    rows_upserted    INT                               DEFAULT 0,
    details          TEXT,
    error_message    TEXT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

