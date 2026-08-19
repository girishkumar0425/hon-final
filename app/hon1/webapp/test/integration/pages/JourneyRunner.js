sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"hon1/test/integration/pages/EmployeesList.gen",
	"hon1/test/integration/pages/EmployeesObjectPage.gen",
	"hon1/test/integration/pages/EmployeeSkillsObjectPage.gen"
], function (JourneyRunner, EmployeesListGenerated, EmployeesObjectPageGenerated, EmployeeSkillsObjectPageGenerated) {
    'use strict';

    const runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('hon1') + '/test/flp.html#app-preview',
        pages: {
			onTheEmployeesListGenerated: EmployeesListGenerated,
			onTheEmployeesObjectPageGenerated: EmployeesObjectPageGenerated,
			onTheEmployeeSkillsObjectPageGenerated: EmployeeSkillsObjectPageGenerated
        },
        async: true
    });

    return runner;
});

