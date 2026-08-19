namespace employee.management;

using { cuid, managed } from '@sap/cds/common';

entity Employee : cuid, managed {
    employeeID  : String(20);
    name        : String(100);
    email       : String(100);
    department  : String(100);
    designation : String(100);
    joiningDate : Date;

    skills         : Composition of many EmployeeSkills
                       on skills.employee = $self;

    certifications : Composition of many EmployeeCertifications
                       on certifications.employee = $self;

    projects       : Composition of many ProjectAssignments
                       on projects.employee = $self;
}

entity Skill : cuid, managed {
    skillName : String(100);
    category  : String(100);
    level     : String(50);
}

entity Certification : cuid, managed {
    certificationName  : String(150);
    issuingOrganization : String(150);
    issueDate          : Date;
    expiryDate         : Date;
}

entity Project : cuid, managed {
    projectName : String(150);
    description : String(500);
    startDate   : Date;
    endDate     : Date;
    status      : String(50);
}

entity EmployeeSkills : cuid, managed {
    employee           : Association to Employee;
    skill              : Association to Skill;
    proficiency        : String(50);
    yearsOfExperience  : Decimal(4,1);
}

entity EmployeeCertifications : cuid, managed {
    employee       : Association to Employee;
    certification  : Association to Certification;
    issueDate      : Date;
    expiryDate     : Date;
}

entity ProjectAssignments : cuid, managed {
    employee    : Association to Employee;
    project     : Association to Project;
    role        : String(100);
    allocation  : Integer;
}