#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532010 "Loan Del"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Loan Del.rdlc';

    dataset
    {
        dataitem("Savings Ledger Entry";"Savings Ledger Entry")
        {
            DataItemTableView = where("Customer No."=filter('SA39113106'|'SA39112047'|'SA39112149'|'SA3911319'|'SA3911275'|'SA667928841'|'SA3911619'|'SA39114582'|'SA667924326'|'SA667927410'|'SA39111666'|'SA667935039'|'SA667936261'));
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                GLEntry.Reset;
                GLEntry.SetRange("Entry No.","Savings Ledger Entry"."Entry No.");
                if GLEntry.FindFirst then  begin
                  "Savings Ledger Entry".Amount:=GLEntry.Amount;
                  "Savings Ledger Entry"."Amount (LCY)":=GLEntry.Amount;
                  "Savings Ledger Entry"."Credit Amount":=GLEntry."Credit Amount";
                  "Savings Ledger Entry"."Credit Amount (LCY)":=GLEntry."Credit Amount";
                  "Savings Ledger Entry"."Posting Date":=GLEntry."Posting Date";
                  "Savings Ledger Entry"."Document Date":=GLEntry."Document Date";
                  "Savings Ledger Entry"."User ID":=GLEntry."User ID";
                  "Savings Ledger Entry".Reversed:=GLEntry.Reversed;
                  "Savings Ledger Entry"."Reversed by Entry No.":=GLEntry."Reversed by Entry No.";
                  "Savings Ledger Entry"."Reversed Entry No.":=GLEntry."Reversed Entry No.";
                  "Savings Ledger Entry".Modify;



                end;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        GLEntry: Record "G/L Entry";
}
