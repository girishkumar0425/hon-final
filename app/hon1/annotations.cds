using EmployeeService as service from '../../srv/service';

annotate service.Employees with @(
    
    /* =========================================================
       OBJECT PAGE HEADER
       ========================================================= */
    UI.HeaderInfo : {
        TypeName : 'Employee',
        TypeNamePlural : 'Employees',

        Title : {
            $Type : 'UI.DataField',
            Value : name
        },

        Description : {
            $Type : 'UI.DataField',
            Value : email
        }
    },

    /* =========================================================
       GENERAL INFORMATION
       ========================================================= */
    UI.FieldGroup #GeneralInformation : {
        $Type : 'UI.FieldGroupType',

        Data : [

            {
                $Type : 'UI.DataField',
                Label : 'Name',
                Value : name
            },

            {
                $Type : 'UI.DataField',
                Label : 'Department',
                Value : department
            },

            {
                $Type : 'UI.DataField',
                Label : 'Role',
                Value : designation
            },

            {
                $Type : 'UI.DataField',
                Label : 'Email',
                Value : email
            },

            {
                $Type : 'UI.DataField',
                Label : 'Employee ID',
                Value : employeeID
            },

            {
                $Type : 'UI.DataField',
                Label : 'Joining Date',
                Value : joiningDate
            }
        ]
    },

    /* =========================================================
       OBJECT PAGE SECTIONS
       ========================================================= */
    UI.Facets : [

        /* ---------- General Information ---------- */
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneralInformationFacet',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneralInformation'
        },

        /* ---------- Skills ---------- */
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'SkillsFacet',
            Label : 'Skills',
            Target : 'skills/@UI.LineItem'
        },

        /* ---------- Certifications ---------- */
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'CertificationsFacet',
            Label : 'Certifications',
            Target : 'certifications/@UI.LineItem'
        },

        /* ---------- Projects ---------- */
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'ProjectsFacet',
            Label : 'Projects',
            Target : 'projects/@UI.LineItem'
        }
    ],

    /* =========================================================
       EMPLOYEE LIST REPORT
       ========================================================= */
    UI.LineItem : [

        {
            $Type : 'UI.DataField',
            Label : 'Employee ID',
            Value : employeeID
        },

        {
            $Type : 'UI.DataField',
            Label : 'Name',
            Value : name
        },

        {
            $Type : 'UI.DataField',
            Label : 'Email',
            Value : email
        },

        {
            $Type : 'UI.DataField',
            Label : 'Department',
            Value : department
        },

        {
            $Type : 'UI.DataField',
            Label : 'Designation',
            Value : designation
        },

        {
            $Type : 'UI.DataField',
            Label : 'Joining Date',
            Value : joiningDate
        }
    ]
);


/* =============================================================
   SKILLS TABLE
   ============================================================= */

annotate service.EmployeeSkills with @(
    UI.LineItem : [

        {
            $Type : 'UI.DataField',
            Label : 'Skill',
            Value : skill.skillName
        },

        {
            $Type : 'UI.DataField',
            Label : 'Category',
            Value : skill.category
        },

        {
            $Type : 'UI.DataField',
            Label : 'Proficiency Level',
            Value : proficiency
        },

        {
            $Type : 'UI.DataField',
            Label : 'Years of Experience',
            Value : yearsOfExperience
        }
    ]
);


/* =============================================================
   CERTIFICATIONS TABLE
   ============================================================= */

annotate service.EmployeeCertifications with @(
    UI.LineItem : [

        {
            $Type : 'UI.DataField',
            Label : 'Certification',
            Value : certification.certificationName
        },

        {
            $Type : 'UI.DataField',
            Label : 'Provider',
            Value : certification.issuingOrganization
        },

        {
            $Type : 'UI.DataField',
            Label : 'Issued At',
            Value : issueDate
        },

        {
            $Type : 'UI.DataField',
            Label : 'Valid Until',
            Value : expiryDate
        }
    ]
);


/* =============================================================
   PROJECTS TABLE
   ============================================================= */

annotate service.ProjectAssignments with @(
    UI.LineItem : [

        {
            $Type : 'UI.DataField',
            Label : 'Project',
            Value : project.projectName
        },

        {
            $Type : 'UI.DataField',
            Label : 'Role',
            Value : role
        },

        {
            $Type : 'UI.DataField',
            Label : 'Allocation',
            Value : allocation
        }
    ]
);