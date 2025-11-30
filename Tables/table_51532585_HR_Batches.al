#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532585 "HR Batches"
{
    // TODO: Replace or verify missing page reference → DrillDownPageID = UnknownPage39005682;
    // TODO: Replace or verify missing page reference → LookupPageID = UnknownPage39005682;

    fields
    {
        field(1; "Batch No."; Code[20])
        {
            NotBlank = false;

            trigger OnValidate()
            begin
                if "Batch No." <> xRec."Batch No." then begin
                    SalesSetup.Get;
                    NoSeriesMgt.TestManual(SalesSetup."Loan Batch Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Description/Remarks"; Text[30])
        {
        }
        field(3; Posted; Boolean)
        {
        }
        field(4; Status; Option)
        {
            OptionCaption = 'Open,Pending Approval,,Approved,Rejected';
            OptionMembers = Open,"Pending Approval",,Approved,Rejected;
        }
        field(5; "Date Created"; Date)
        {
        }
        field(6; "Posting Date"; Date)
        {

            trigger OnValidate()
            begin
                if "Posting Date" > Today then
                    Error('Posting Date cannot be in the future');
            end;
        }
        field(7; "Posted By"; Code[20])
        {
        }
        field(8; "Prepared By"; Code[20])
        {
        }
        field(9; "Batch Date"; Date)
        {
        }
        field(10; "Mode Of Disbursement"; Option)
        {
            OptionCaption = ',Individual Cheques,Cheque,Transfer to FOSA,FOSA Loans';
            OptionMembers = ,"Individual Cheques",Cheque,"Transfer to FOSA","FOSA Loans";

            trigger OnValidate()
            begin
                if ("Mode Of Disbursement" = "mode of disbursement"::"Individual Cheques") or
                ("Mode Of Disbursement" = "mode of disbursement"::Cheque) then
                    Message('Ensure Cheque numbers are entered before posting the batch')
;
            END;
        }
        field(11; "Document No."; Code[20])
        {
        }
        field(12; "BOSA Bank Account"; Code[20])
        {
            TableRelation = "G/L Account"."No.";

            trigger OnValidate()
            begin
                if ("Mode Of Disbursement" = "mode of disbursement"::"Individual Cheques") or ("Mode Of Disbursement" = "mode of disbursement"::Cheque) then
;
            END;
        }
        field(13; "No. Series"; Code[10])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(14; "Approvals Remarks"; Text[150])
        {
        }
        field(15; "Total Loan Amount"; Decimal)
        {
            CalcFormula = sum("HR Staff Loan Request"."Amount to Disperse" where(Status = filter(Approved),
                                                                                  "Batch No." = field("Batch No."),
                                                                                  Selected = const(true)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(17; "Cheque No."; Code[20])
        {
        }
        field(18; "Batch Type"; Option)
        {
            OptionMembers = ,Loans,Imprest,Overtime;

            trigger OnValidate()
            begin
                EntryNo := 0;


                /*
                ApprovalsSetup.RESET;
                ApprovalsSetup.SETRANGE(ApprovalsSetup."Approval Type","Batch Type");
                IF ApprovalsSetup.FIND('-') THEN BEGIN
                MovementTracker.INIT;
                MovementTracker."Entry No.":=EntryNo;
                MovementTracker."Document No.":="Batch No.";
                MovementTracker."Approval Type":=ApprovalsSetup."Approval Type";
                MovementTracker.Stage:=ApprovalsSetup.Stage;
                MovementTracker."Current Location":=TRUE;
                MovementTracker.Status:=MovementTracker.Status::"Being Processed";
                MovementTracker.Description:=ApprovalsSetup.Description;
                MovementTracker.Station:=ApprovalsSetup.Station;
                MovementTracker."Date/Time In":=CREATEDATETIME(TODAY,TIME);
                MovementTracker.INSERT(TRUE);*/




                /*IF "Batch Type" = "Batch Type"::Loans THEN
                "Mode Of Disbursement":="Mode Of Disbursement"::"Individual Cheques";*/

            end;
        }
        field(19; "Special Advance Posted"; Boolean)
        {
        }
        field(20; "FOSA Bank Account"; Code[20])
        {
            TableRelation = "Bank Account"."No.";
        }
        field(21; "No of Loans"; Integer)
        {
            CalcFormula = count("HR Staff Loan Request" where("Batch No." = field("Batch No."),
                                                               Selected = const(true)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(22; "Post to Loan Control"; Boolean)
        {

            trigger OnValidate()
            begin
                /*IF "Batch Type" <> "Batch Type"::"7" THEN
                ERROR('Only applicable for branch loans'); */

            end;
        }
        field(23; "Total Appeal Amount"; Decimal)
        {
            Editable = false;
        }
        field(24; Source; Option)
        {
            OptionCaption = 'BOSA,FOSA,MICRO';
            OptionMembers = BOSA,FOSA,MICRO;
        }
        field(26; "Finance Approval"; Boolean)
        {
        }
        field(27; "Audit Approval"; Boolean)
        {
        }
        field(28; "Responcibility Center"; Code[30])
        {
            TableRelation = "Responsibility CenterBR".Code;
        }
    }

    keys
    {
        key(Key1; "Batch No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        if Posted = true then
            Error('You can not delete a posted batch.');
    end;

    trigger OnInsert()
    begin
        if "Batch No." = '' then begin
            SalesSetup.Get();
            SalesSetup.TestField(SalesSetup."Loan Batch Nos.");
            NoSeriesMgt.InitSeries(SalesSetup."Loan Batch Nos.", xRec."No. Series", 0D, "Batch No.", "No. Series");

        end;
        //ERROR('You dont have permission to create %1 batches',"Batch Type")
    end;

    trigger OnModify()
    begin
        if Posted = true then
            Error('You can not modify a posted batch.');
    end;

    var
        SalesSetup: Record "HR Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        EntryNo: Integer;
}

