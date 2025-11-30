#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532304 "Cashier Transactions List"
{
    ApplicationArea = All;
    CardPageID = "Cashier Transactions";
    Editable = false;
    PageType = List;
    SourceTable = "Cashier Transactions";
    SourceTableView = where(Posted = const(false));
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(No; Rec.No)
                {
                    ApplicationArea = All;
                }
                field("Account No"; Rec."Account No")
                {
                    ApplicationArea = All;
                }
                field("Account Name"; Rec."Account Name")
                {
                    ApplicationArea = All;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                }
                field(Posted; Rec.Posted)
                {
                    ApplicationArea = All;
                }
                field(Cashier; Rec.Cashier)
                {
                    ApplicationArea = All;
                }
                field("Transaction Date"; Rec."Transaction Date")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Discount Cheque")
            {
                ApplicationArea = All;
                Image = MakeAgreement;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = false;
                RunObject = Page "Cheque Discounting";
                RunPageLink = No = field(No),
                              Type = const("Cheque Deposit");
            }
            action("Stop Cheque")
            {
                ApplicationArea = All;
                Image = VoidCheck;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    SaccoT: Codeunit "Sacco Transactions";
                begin

                    SaccoT.StopCheque(Rec);
                end;
            }
            action("Clear Lien")
            {
                ApplicationArea = All;
                Image = Delegate;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin

                    if Rec.Type <> Rec.Type::Lien then
                        Error('Only applicable to Lien');

                    if Confirm('Are you sure you want to process the selected transactions?', false) = true then begin

                        Rec."Cheque Status" := Rec."cheque status"::Honoured;
                        Rec."Date Cleared" := Today;
                        Rec."Cleared By" := UserId;
                        Rec.Modify;

                        Message('Lien processed successfully');

                    end;
                end;
            }
        }
    }

    trigger OnInit()
    begin
        Temp.Get(UserId);

        Jtemplate := Temp."Cashier Journal Template";
        Jbatch := Temp."Cashier Journal Batch";
        TillNo := Temp."Default  Bank";
        MemberNo := Temp."Member No.";
        Excess := Temp."Excess Account";
        Shortage := Temp."Shortage Account";

        if Jtemplate = '' then begin
            Error(Text0001);
        end;
        if Jbatch = '' then begin
            Error(Text0002);
        end;

        if TillNo = '' then begin
            Error(Text0003);
        end;

        if MemberNo = '' then begin
            Error(Text0004);
        end;

        if Shortage = '' then begin
            Error(Text0005);
        end;

        if Excess = '' then begin
            Error(Text0006);
        end;
    end;

    trigger OnOpenPage()
    begin
        Rec.SetRange(Rec.Cashier, UserId);
    end;

    var
        Temp: Record "Banking User Template";
        Jtemplate: Code[20];
        Jbatch: Code[20];
        TillNo: Code[20];
        MemberNo: Code[20];
        Text0001: label 'Ensure the Cashier journal Template is set up in Banking User Setup';
        Text0002: label 'Ensure the Cashier journal Batch is set up in Banking User Setup';
        Text0003: label 'Ensure the Default Bank is set up in Banking User Setup';
        Text0004: label 'Ensure the Cashier Member no is set up in Banking User Setup';
        Excess: Code[20];
        Shortage: Code[20];
        Text0005: label 'Ensure the Cashier Shortage Account is set up in Banking User Setup';
        Text0006: label 'Ensure the Cashier Excess Account iis set up in Banking User Setup';
}

