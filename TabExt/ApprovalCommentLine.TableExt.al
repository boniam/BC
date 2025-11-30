#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532088 tableextension70000058 extends "Approval Comment Line" 
{
    fields
    {

        //Unsupported feature: Code Insertion on "Comment(Field 7)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
            /*
            "User ID":=USERID;
            "Date and Time":=CURRENTDATETIME;
            */
        //end;
        field(39003900;"Approved Days";Decimal)
        {
        }
        field(39003901;"Approved Start Date";Date)
        {
        }
        field(39003902;"Approved Return Date";Date)
        {
        }
        field(39003903;Reason;Text[100])
        {
        }
        field(39003904;"Leave Allowance Granted";Boolean)
        {
        }
        field(39003905;"Driver Code";Code[10])
        {
        }
        field(39003906;"Vehicle Registration";Text[30])
        {
        }
    }


    //Unsupported feature: Code Modification on "OnInsert".

    //trigger OnInsert()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        EVALUATE("Table ID",GETFILTER("Table ID"));
        IF EVALUATE("Document Type",GETFILTER("Document Type")) THEN;
        IF EVALUATE("Document No.",GETFILTER("Document No.")) THEN;
        EVALUATE("Record ID to Approve",GETFILTER("Record ID to Approve"));
        "User ID" := USERID;
        "Date and Time" := CREATEDATETIME(TODAY,TIME);
        IF "Entry No." = 0 THEN
          "Entry No." := GetNextEntryNo;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..5
        "Date and Time" :=CURRENTDATETIME;// CREATEDATETIME(TODAY,TIME);
        IF "Entry No." = 0 THEN
          "Entry No." := GetNextEntryNo;
        */
    //end;
}
