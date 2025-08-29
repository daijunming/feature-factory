-- 特征需求表 (Feature Requirements Table)
CREATE TABLE feature_requirements (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    requestor VARCHAR(100) NOT NULL,
    business_unit VARCHAR(100),
    priority ENUM('HIGH', 'MEDIUM', 'LOW') DEFAULT 'MEDIUM',
    status ENUM('SUBMITTED', 'IN_REVIEW', 'APPROVED', 'IN_DEVELOPMENT', 'TESTING', 'DEPLOYED', 'REJECTED') DEFAULT 'SUBMITTED',
    deadline DATE,
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 需求评估表 (Requirement Assessments Table)
CREATE TABLE requirement_assessments (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    requirement_id BIGINT NOT NULL,
    assessor VARCHAR(100) NOT NULL,
    technical_complexity ENUM('LOW', 'MEDIUM', 'HIGH'),
    estimated_effort INT, -- Estimated effort in hours
    data_source_availability BOOLEAN,
    compliance_risk ENUM('LOW', 'MEDIUM', 'HIGH'),
    assessment_notes TEXT,
    assessment_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (requirement_id) REFERENCES feature_requirements(id)
);
