const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {

    const {
        Employees,
        Skills,
        EmployeeSkills,
        Certifications,
        EmployeeCertifications,
        ProjectAssignments
    } = this.entities;


    // =========================================================
    // ASSIGN SKILL
    // =========================================================

    this.on('AssignSkill', async (req) => {

        const { EmployeeID, SkillID } = req.data;

        req.log.info(`AssignSkill started: EmployeeID=${EmployeeID}, SkillID=${SkillID}`);

        // Check employee
        const employee = await SELECT.one
            .from(Employees)
            .where({ ID: EmployeeID });

        if (!employee) {
            req.log.error(`AssignSkill failed: Employee not found: ${EmployeeID}`);
            req.error(404, 'Employee not found');
        }

        // Check skill
        const skill = await SELECT.one
            .from(Skills)
            .where({ ID: SkillID });

        if (!skill) {
            req.log.error(`AssignSkill failed: Skill not found: ${SkillID}`);
            req.error(404, 'Skill not found');
        }

        // Check if already assigned
        const existing = await SELECT.one
            .from(EmployeeSkills)
            .where({
                employee_ID: EmployeeID,
                skill_ID: SkillID
            });

        if (existing) {
            req.log.warn(`Skill already assigned: EmployeeID=${EmployeeID}, SkillID=${SkillID}`);
            return false;
        }

        // Assign skill
        await INSERT.into(EmployeeSkills).entries({
            employee_ID: EmployeeID,
            skill_ID: SkillID,
            proficiencyLevel: skill.proficiencyLevel
        });

        req.log.info(`Skill assigned successfully: EmployeeID=${EmployeeID}, SkillID=${SkillID}`);

        return true;
    });


    // =========================================================
    // UPDATE / ASSIGN CERTIFICATION
    // =========================================================

    this.on('UpdateCertification', async (req) => {

        const { EmployeeID, CertID } = req.data;

        req.log.info(`UpdateCertification started: EmployeeID=${EmployeeID}, CertID=${CertID}`);

        // Check employee
        const employee = await SELECT.one
            .from(Employees)
            .where({ ID: EmployeeID });

        if (!employee) {
            req.log.error(`UpdateCertification failed: Employee not found: ${EmployeeID}`);
            req.error(404, 'Employee not found');
        }

        // Check certification
        const certification = await SELECT.one
            .from(Certifications)
            .where({ ID: CertID });

        if (!certification) {
            req.log.error(`UpdateCertification failed: Certification not found: ${CertID}`);
            req.error(404, 'Certification not found');
        }

        // Check if already assigned
        const existing = await SELECT.one
            .from(EmployeeCertifications)
            .where({
                employee_ID: EmployeeID,
                certification_ID: CertID
            });

        if (existing) {
            req.log.warn(`Certification already assigned: EmployeeID=${EmployeeID}, CertID=${CertID}`);
            return false;
        }

        // Assign certification
        await INSERT.into(EmployeeCertifications).entries({
            employee_ID: EmployeeID,
            certification_ID: CertID
        });

        req.log.info(`Certification updated successfully: EmployeeID=${EmployeeID}, CertID=${CertID}`);

        return true;
    });


    // =========================================================
    // GET SKILL SUMMARY
    // =========================================================

    this.on('GetSkillSummary', async (req) => {

        const { EmployeeID } = req.data;

        req.log.info(`GetSkillSummary started: EmployeeID=${EmployeeID}`);

        // Check employee
        const employee = await SELECT.one
            .from(Employees)
            .where({ ID: EmployeeID });

        if (!employee) {
            req.log.error(`GetSkillSummary failed: Employee not found: ${EmployeeID}`);
            req.error(404, 'Employee not found');
        }

        // Get employee skills
        const skills = await SELECT
            .from(EmployeeSkills)
            .where({
                employee_ID: EmployeeID
            });

        if (!skills.length) {
            req.log.info(`No skills assigned to EmployeeID=${EmployeeID}`);
            return 'No skills assigned';
        }

        req.log.info(`EmployeeID=${EmployeeID} has ${skills.length} skill(s) assigned`);

        return `Employee has ${skills.length} skill(s) assigned`;
    });

});