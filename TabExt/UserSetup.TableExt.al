#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532050 tableextension70000020 extends "User Setup" 
{
    fields
    {

        //Unsupported feature: Property Deletion (ValidateTableRelation) on ""User ID"(Field 1)".

        field(5901;"Modify Agent Device ID";Boolean)
        {
        }
        field(50000;"Unlimited PV Amount Approval";Boolean)
        {
        }
        field(50001;"PV Amount Approval Limit";Decimal)
        {
        }
        field(50002;"Unlimited PettyAmount Approval";Boolean)
        {
        }
        field(50003;"Petty C Amount Approval Limit";Decimal)
        {
        }
        field(50004;"Unlimited Imprest Amt Approval";Boolean)
        {
        }
        field(50005;"Imprest Amount Approval Limit";Decimal)
        {
        }
        field(50006;"Unlimited Store RqAmt Approval";Boolean)
        {
        }
        field(50007;"Store Req. Amt Approval Limit";Decimal)
        {
        }
        field(50008;"Global Dimension 1 Code";Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            Description = 'Stores the reference to the first global dimension in the database';
            NotBlank = false;
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(1));
        }
        field(50009;"Global Dimension 2 Code";Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            Description = 'Stores the reference of the second global dimension in the database';
            NotBlank = false;
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(2));
        }
        field(50010;"Shortcut Dimension 3 Code";Code[20])
        {
            CaptionClass = '1,2,3';
            Caption = 'Shortcut Dimension 3 Code';
            Description = 'Stores the reference of the Third global dimension in the database';
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(3));
        }
        field(50011;"Shortcut Dimension 4 Code";Code[20])
        {
            CaptionClass = '1,2,4';
            Caption = 'Shortcut Dimension 4 Code';
            Description = 'Stores the reference of the Third global dimension in the database';
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(4));
        }
        field(50012;"Unlimited ImprestSurr Amt Appr";Boolean)
        {
        }
        field(50013;"ImprestSurr Amt Approval Limit";Decimal)
        {
        }
        field(50014;"Unlimited Interbank Amt Appr";Boolean)
        {
        }
        field(50015;"Interbank Amt Approval Limit";Decimal)
        {
        }
        field(50016;"Imprest Account";Code[20])
        {
            Description = 'Travel Advance';
            TableRelation = Customer."No." where ("Account Type"=const("Travel Advance"));
        }
        field(50017;"Post JVs";Boolean)
        {
        }
        field(50018;"Post Bank Rec";Boolean)
        {
        }
        field(50019;"Unlimited Receipt Amt Approval";Boolean)
        {
        }
        field(50020;"Receipt Amt Approval Limit";Decimal)
        {
        }
        field(50021;"Unlimited Claim Amt Approval";Boolean)
        {
        }
        field(50022;"Claim Amt Approval Limit";Decimal)
        {
        }
        field(50023;"Unlimited Advance Amt Approval";Boolean)
        {
        }
        field(50024;"Advance Amt Approval Limit";Decimal)
        {
        }
        field(50025;"Unlimited AdvSurr Amt Approval";Boolean)
        {
        }
        field(50026;"AdvSurr Amt Approval Limit";Decimal)
        {
        }
        field(50027;"Other Advance Staff Account";Code[20])
        {
            Description = 'Other Advances';
            TableRelation = Customer."No." where ("Account Type"=const("Travel Advance"));
        }
        field(50028;"Employee No.";Code[10])
        {
            TableRelation = Employee."No.";
        }
        field(50030;"Office/Group";Code[10])
        {
            TableRelation = "Responsibility Center";
        }
        field(50031;"Responsibility Centre";Code[20])
        {
            Description = 'LookUp to Responsibility Center BR';
            TableRelation = "Responsibility CenterBR";
        }
        field(50032;"Allow Collateral Release";Boolean)
        {
        }
        field(50090;"Mobile Number";Code[30])
        {
        }
        field(50092;"Notify Aniversary";Boolean)
        {
        }
        field(50093;"charge statement";Boolean)
        {
        }
        field(50094;"View/Print Statement";Boolean)
        {
        }
        field(50095;"Edit Paybill";Boolean)
        {
        }
        field(50096;"Can Edit Bank";Boolean)
        {
        }
        field(50097;"Can Edit Chart of Accounts";Boolean)
        {
        }
        field(39004041;"Allow Posting From [Time]";Time)
        {
            Caption = 'Allow Posting From [Time]';
        }
        field(39004042;"Allow Posting To [Time]";Time)
        {
            Caption = 'Allow Posting To [Time]';
        }
        field(39004043;"Show Hidden";Boolean)
        {
        }
        field(39004044;"Allow Payroll";Boolean)
        {
        }
        field(39004045;"Allow Reversal";Boolean)
        {
        }
        field(39004046;"Companies Access";Boolean)
        {
        }
        field(39004047;"Allow Viewing of SavingsAccts";Boolean)
        {
        }
        field(39004048;"Staff/Farm No";Code[20])
        {
            TableRelation = Members."Payroll/Staff No./Farm No.";
        }
        field(39004049;"Member No";Code[20])
        {
            TableRelation = Members."No.";

            trigger OnValidate()
            begin
                 Members.Reset;
                 Members.SetRange(Members."No.", Rec."Member No");
                 if Members.Find('-') then begin
                   Rec."Staff/Farm No":=Members."Payroll/Staff No./Farm No.";
                 end;
            end;
        }
        field(39004050;"Edit Acc Schedules";Boolean)
        {
        }
        field(39004051;"View journal";Boolean)
        {
        }
        field(39004052;"View Banks";Boolean)
        {
        }
        field(39004053;"View Savings Statement";Boolean)
        {
        }
    }

    var
        Members: Record Members;
}
