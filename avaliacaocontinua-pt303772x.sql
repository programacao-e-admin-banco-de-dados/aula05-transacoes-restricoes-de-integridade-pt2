-- Questão 01: Criar o schema
CREATE SCHEMA avaliacaocontinua;

-- Questão 02: Tabela company
CREATE TABLE avaliacaocontinua.company (
    company_name NVARCHAR(200) NOT NULL,
    city NVARCHAR(100) NULL,
    CONSTRAINT PK_company PRIMARY KEY (company_name)
);

-- Questão 03: Tabela employee
CREATE TABLE avaliacaocontinua.employee (
    person_name NVARCHAR(200) NOT NULL,
    street NVARCHAR(200) NULL,
    city NVARCHAR(100) NULL,
    CONSTRAINT PK_employee PRIMARY KEY (person_name)
);

-- Questão 04: Tabela manages
CREATE TABLE avaliacaocontinua.manages (
    person_name NVARCHAR(200) NOT NULL,
    manager_name NVARCHAR(200) NULL,
    CONSTRAINT PK_manages PRIMARY KEY (person_name)
);

-- Questão 05: Tabela works
CREATE TABLE avaliacaocontinua.works (
    person_name NVARCHAR(200) NOT NULL,
    company_name NVARCHAR(200) NOT NULL,
    salary DECIMAL(10,2) NULL,
    CONSTRAINT PK_works PRIMARY KEY (person_name)
);

-- Questão 06: FK works -> employee
ALTER TABLE avaliacaocontinua.works
ADD CONSTRAINT FK_works_employee
    FOREIGN KEY (person_name)
    REFERENCES avaliacaocontinua.employee(person_name)
    ON UPDATE CASCADE
    ON DELETE CASCADE;

-- Questão 07: FK works -> company
ALTER TABLE avaliacaocontinua.works
ADD CONSTRAINT FK_works_company
    FOREIGN KEY (company_name)
    REFERENCES avaliacaocontinua.company(company_name)
    ON UPDATE CASCADE
    ON DELETE CASCADE;

-- Questão 08: FK manages -> employee
ALTER TABLE avaliacaocontinua.manages
ADD CONSTRAINT FK_manages_employee
    FOREIGN KEY (person_name)
    REFERENCES avaliacaocontinua.employee(person_name)
    ON UPDATE CASCADE
    ON DELETE CASCADE;