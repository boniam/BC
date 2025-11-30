#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532176 pageextension70000061 extends "Acc. Sched. KPI Web Service" 
{

    //Unsupported feature: Code Modification on "InitSetupData(PROCEDURE 1)".

    //procedure InitSetupData();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IF NOT GUIALLOWED THEN
          WORKDATE := LogInManagement.GetDefaultWorkDate;
        AccSchedKPIWebSrvSetup.GET;
        AccSchedKPIWebSrvSetup.TestValues;
        AccSchedKPIWebSrvLine.FINDSET;
        #6..37
        AccSchedKPIWebSrvSetup.GetPeriodLength(NoOfLines,StartDate,EndDate);
        NoOfLines *= NoOfActiveAccSchedLines;
        LastClosedDate := AccSchedKPIWebSrvSetup.GetLastClosedAccDate;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #3..40
        */
    //end;

    //Unsupported feature: Deletion (VariableCollection) on "InitSetupData(PROCEDURE 1).LogInManagement(Variable 1002)".

}
