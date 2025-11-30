#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532333 "Member withdrawal Notice"
{

    fields
    {
        field(1;"No.";Code[20])
        {
        }
        field(2;"Member No.";Code[20])
        {
            TableRelation = Members;

            trigger OnValidate()
            begin
                if Members.Get("Member No.") then
                  Name:=Members.Name;
                  "Global Dimension 1 Code":= Members."Global Dimension 1 Code";
                  "Global Dimension 2 Code":= Members."Global Dimension 2 Code";
            end;
        }
        field(3;"Reason for withdrawal";Text[250])
        {
        }
        field(4;"Withdrawa Noticel Date";Date)
        {

            trigger OnValidate()
            begin
                if "Withdrawa Noticel Date"<Today then Error(ErrMsg);

                GeneralSetUp.Get;
                GeneralSetUp.TestField(GeneralSetUp."Withdrawal Notice period");
                "Maturity Date":=CalcDate(Format(GeneralSetUp."Withdrawal Notice period"),"Withdrawa Noticel Date");
            end;
        }
        field(5;"Maturity Date";Date)
        {
        }
        field(6;"Entered By";Code[50])
        {
        }
        field(7;"Date Entered";Date)
        {
        }
        field(8;"Time Entered";Time)
        {
        }
        field(9;Status;Option)
        {
            OptionCaption = 'Open,Pending,Approved,Rejected';
            OptionMembers = Open,Pending,Approved,Rejected;
        }
        field(10;"No. Series";Code[10])
        {
        }
        field(11;Name;Text[50])
        {
        }
        field(12;"Global Dimension 1 Code";Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(1));
        }
        field(13;"Global Dimension 2 Code";Code[20])
        {
            CaptionClass = '1,1,2';
            Caption = 'Global Dimension 2 Code';
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(2));
        }
    }

    keys
    {
        key(Key1;"No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        if Status=Status::Approved then
          Error(Txt00001);
    end;

    trigger OnInsert()
    begin
        if "No."= '' then begin
          NoSetup.Get();
          NoSetup.TestField(NoSetup."Withdrawal Notice");
          NoSeriesMgt.InitSeries(NoSetup."Withdrawal Notice",xRec."No. Series",0D,"No.","No. Series");
          end;

        "Date Entered":=Today;
        "Time Entered":=Time;
        "Entered By":=UserId;
    end;

    var
        NoSetup: Record "Credit Nos. Series";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        Members: Record Members;
        GeneralSetUp: Record "General Set-Up";
        Txt00001: label 'You cannot delete approved record';
        ErrMsg: label 'You cannot base Withdrawa Noticel Date in the past';
}
