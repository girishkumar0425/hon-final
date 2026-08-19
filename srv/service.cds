using { employee.management as db } from '../db/schema';

@path: '/employee'
@odata: { version: '4.01' }
service EmployeeService {

    entity Employees
        as projection on db.Employee;

    entity Skills
        as projection on db.Skill;

    entity Projects
        as projection on db.Project;

    entity Certifications
        as projection on db.Certification;

    entity EmployeeSkills
        as projection on db.EmployeeSkills;

    entity EmployeeCertifications
        as projection on db.EmployeeCertifications;

    entity ProjectAssignments
        as projection on db.ProjectAssignments;

    action AssignSkill(
        EmployeeID : UUID,
        SkillID    : UUID
    ) returns Boolean;

    action UpdateCertification(
        EmployeeID : UUID,
        CertID     : UUID
    ) returns Boolean;

    function GetSkillSummary(
        EmployeeID : UUID
    ) returns String;
}