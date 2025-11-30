tableextension 51532030 "Document Attachment Ext" extends "Document Attachment"
{
    fields
    {
        // Add custom field to classify HR document types
        field(51533001; "HR Document Type"; Option)
        {
            Caption = 'HR Document Type';
            OptionMembers = "","ID Copy","Certificate","Contract","Photo","CV","Disability Certificate","Other";
            OptionCaption = ' ,ID Copy,Certificate,Contract,Photo,CV,Disability Certificate,Other';
        }
    }
}
