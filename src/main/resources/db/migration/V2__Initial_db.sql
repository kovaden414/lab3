CREATE TABLE tenants (
     id BIGSERIAL PRIMARY KEY,
     first_name VARCHAR(100) NOT NULL,
     last_name VARCHAR(100) NOT NULL,
     address VARCHAR(255) NOT NULL,
     phone VARCHAR(20)
);

CREATE TABLE work_types (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description VARCHAR(255)
);

CREATE TABLE dispatchers (
     id BIGSERIAL PRIMARY KEY,
     first_name VARCHAR(100) NOT NULL,
     last_name VARCHAR(100) NOT NULL,
     phone VARCHAR(20)
);

CREATE TABLE workers (
     id BIGSERIAL PRIMARY KEY,
     first_name VARCHAR(100) NOT NULL,
     last_name VARCHAR(100) NOT NULL,
     specialization VARCHAR(100)
);

CREATE TABLE work_requests (
       id BIGSERIAL PRIMARY KEY,
       tenant_id BIGINT NOT NULL,
       work_type_id BIGINT NOT NULL,
       scale VARCHAR(255) NOT NULL,
       preferred_time TIMESTAMP NOT NULL,
       status VARCHAR(50) NOT NULL,

       CONSTRAINT fk_request_tenant
           FOREIGN KEY (tenant_id)
               REFERENCES tenants(id),

       CONSTRAINT fk_request_work_type
           FOREIGN KEY (work_type_id)
               REFERENCES work_types(id)
);

CREATE TABLE brigades (
      id BIGSERIAL PRIMARY KEY,
      name VARCHAR(100) NOT NULL,
      dispatcher_id BIGINT NOT NULL,

      CONSTRAINT fk_brigade_dispatcher
          FOREIGN KEY (dispatcher_id)
              REFERENCES dispatchers(id)
);

CREATE TABLE brigade_workers (
     brigade_id BIGINT NOT NULL,
     worker_id BIGINT NOT NULL,

     PRIMARY KEY (brigade_id, worker_id),

     CONSTRAINT fk_bw_brigade
         FOREIGN KEY (brigade_id)
             REFERENCES brigades(id),

     CONSTRAINT fk_bw_worker
         FOREIGN KEY (worker_id)
             REFERENCES workers(id)
);

CREATE TABLE work_plans (
    id BIGSERIAL PRIMARY KEY,
    request_id BIGINT NOT NULL,
    brigade_id BIGINT NOT NULL,
    scheduled_time TIMESTAMP NOT NULL,
    status VARCHAR(50) NOT NULL,

    CONSTRAINT fk_plan_request
        FOREIGN KEY (request_id)
            REFERENCES work_requests(id),

    CONSTRAINT fk_plan_brigade
        FOREIGN KEY (brigade_id)
            REFERENCES brigades(id)
);
