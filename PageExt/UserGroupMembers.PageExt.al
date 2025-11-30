// #pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
// PageExtension 51532396 pageextension70000268 extends "User Group Members" 
// {
//     layout
//     {

//         //Unsupported feature: Property Modification (SourceExpr) on "UserName(Control 3)".


//         //Unsupported feature: Property Modification (Name) on "UserName(Control 3)".


//         //Unsupported feature: Property Insertion (TableRelation) on "UserName(Control 3)".


//         //Unsupported feature: Code Modification on "SelectedCompany(Control 5).OnValidate".

//         //trigger OnValidate()
//         //Parameters and return type have not been exported.
//         //>>>> ORIGINAL CODE:
//         //begin
//             /*
//             UpdateCompany;
//             */
//         //end;
//         //>>>> MODIFIED CODE:
//         //begin
//             /*
//             Company.Name := SelectedCompany;
//             IF SelectedCompany <> '' THEN BEGIN
//               Company.FIND('=<>');
//               SelectedCompany := Company.Name;
//             END;
//             SETRANGE("Company Name",Company.Name);
//             CurrPage.UPDATE(FALSE);
//             */
//         //end;
//         modify(UserName)
//         {
//             Visible = false;
//         }
//         modify(UserName)
//         {
//             Visible = false;
//         }

//         //Unsupported feature: Property Deletion (CaptionML) on "UserName(Control 3)".

//     }


//     //Unsupported feature: Code Modification on "OnOpenPage".

//     //trigger OnOpenPage()
//     //>>>> ORIGINAL CODE:
//     //begin
//         /*
//         SelectedCompany := COMPANYNAME;
//         UpdateCompany;
//         */
//     //end;
//     //>>>> MODIFIED CODE:
//     //begin
//         /*
//         SETRANGE("Company Name",Company.Name);
//         */
//     //end;

//     //Unsupported feature: Property Deletion (DelayedInsert).

// }
//TODO