#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532060 tableextension70000030 extends Resource 
{
    fields
    {

        //Unsupported feature: Property Modification (Data type) on "County(Field 54)".

    }

    //Unsupported feature: Code Modification on "OnDelete".

    //trigger OnDelete()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        CheckJobPlanningLine;

        MoveEntries.MoveResEntries(Rec);
        #4..40
        ResUnitMeasure.DELETEALL;

        SalesOrderLine.SETCURRENTKEY(Type,"No.");
        SalesOrderLine.SETRANGE(Type,SalesOrderLine.Type::Resource);
        SalesOrderLine.SETRANGE("No.","No.");
        IF SalesOrderLine.FINDFIRST THEN
          ERROR(SalesDocumentExistsErr,"No.",SalesOrderLine."Document Type");

        IF ExistUnprocessedTimeSheets THEN
          ERROR(Text006,TABLECAPTION,"No.");

        DimMgt.DeleteDefaultDim(DATABASE::Resource,"No.");
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..43
        SalesOrderLine.SETFILTER("Document Type",'%1|%2',
          SalesOrderLine."Document Type"::Order,
          SalesOrderLine."Document Type"::"Return Order");
        SalesOrderLine.SETRANGE(Type,SalesOrderLine.Type::Resource);
        SalesOrderLine.SETRANGE("No.","No.");
        IF SalesOrderLine.FINDFIRST THEN BEGIN
          IF SalesOrderLine."Document Type" = SalesOrderLine."Document Type"::Order THEN
            ERROR(Text000,TABLECAPTION,"No.");
          IF SalesOrderLine."Document Type" = SalesOrderLine."Document Type"::"Return Order" THEN
            ERROR(Text003,TABLECAPTION,"No.");
        END;
        #48..52
        */
    //end;

    var
        Text000: label 'You cannot delete %1 %2 because there are one or more outstanding Sales Orders that include this resource.';

    var
        Text003: label 'You cannot delete %1 %2 because there are one or more outstanding Sales Return Orders that include this resource.';
}
