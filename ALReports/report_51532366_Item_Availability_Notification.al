#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532366 "Item Availability Notification"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem("Purchases & Payables Setup"; "Purchases & Payables Setup")
        {
            DataItemTableView = sorting("Primary Key");
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                Item.Reset;
                Item.CalcFields("Net Change");
                Item.SetFilter(Item."Reorder Point", '<>%1', 0);
                if Item.FindSet then begin
                    Clear(smtp);
                    CompanyInfo.Get;
                    Recipients.add("Purchases & Payables Setup"."Item Reorder Notific Email");
                    CcRecipients.Add(CompanyInfo."E-Mail");
                    smtp.Create(
    Recipients,    // To Recipient
    'Dynamics NAV Reorder Items: ' + Format(Today),               // Subject
    'Dear Team,<br><br>' +
    'Find attached the list of items for reorder.<br><br>' +
    'Kind Regards,<br>' + COMPANYNAME,                            // Body (HTML)
    true,                                                         // HTML = true
    Recipients,    // To Recipients (again, if helper requires)
    CcRecipients                                                  // Optional CC
);

                    smtp.AppendToBody('<br>');
                    repeat
                        Item.CalcFields("Net Change");
                        if (Item."Net Change" <= Item."Reorder Point") then begin
                            smtp.AppendToBody('&nbsp' + Item."No." + '&nbsp&nbsp' + Item.Description + ';  Current Quantity - ' + Format(Item."Net Change") + '  Reorder Point - ' + Format(Item."Reorder Point"));
                            smtp.AppendToBody('<br>');
                            smtp.AppendToBody('<br>');
                        end;
                    until Item.Next = 0;
                    //EMAIL.Send(smtp, Enum::"Email Scenario"::Default);();
                    EMAIL.Send(smtp, Enum::"Email Scenario"::Default);
                end;
                /*
                Item.RESET;
                Item.SETFILTER(Item."Reorder Point",'<>%1',0);
                IF Item.FINDSET THEN
                repeat
                MESSAGE('%1 %2 %3',Item."No.",Item."Net Change",Item."Reorder Point");
                UNTIL Item.next= 0;
                */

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
        Item: Record Item;
        smtp: Codeunit "Email Message";
        EMAIL: Codeunit Email;
        Recipients: List of [text];
        CcRecipients: List of [text];
        bccRecipients: List of [text];
        CompanyInfo: Record "Company Information";
}
