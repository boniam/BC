#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532293 pageextension70000165 extends "Report Selection - Inventory" 
{
    layout
    {
        modify(ReportUsage2)
        {
            OptionCaption = 'Transfer Order,Transfer Shipment,Transfer Receipt,Inventory Period Test';
        }
    }

    //Unsupported feature: Property Modification (OptionString) on "ReportUsage2(Variable 1000)".

    //var
        //>>>> ORIGINAL VALUE:
        //ReportUsage2 : "Transfer Order","Transfer Shipment","Transfer Receipt","Inventory Period Test","Assembly Order","Posted Assembly Order";
        //Variable type has not been exported.
        //>>>> MODIFIED VALUE:
        //ReportUsage2 : "Transfer Order","Transfer Shipment","Transfer Receipt","Inventory Period Test";
        //Variable type has not been exported.


    //Unsupported feature: Code Modification on "SetUsageFilter(PROCEDURE 1)".

    //procedure SetUsageFilter();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        FILTERGROUP(2);
        CASE ReportUsage2 OF
          ReportUsage2::"Transfer Order":
        #4..7
            SETRANGE(Usage,Usage::Inv3);
          ReportUsage2::"Inventory Period Test":
            SETRANGE(Usage,Usage::"Invt. Period Test");
          ReportUsage2::"Assembly Order":
            SETRANGE(Usage,Usage::"Asm. Order");
          ReportUsage2::"Posted Assembly Order":
            SETRANGE(Usage,Usage::"P.Assembly Order");
        END;
        FILTERGROUP(0);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..10
        END;
        FILTERGROUP(0);
        */
    //end;
}
