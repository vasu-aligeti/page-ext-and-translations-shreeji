pageextension 58148 PurchaseOrderArchivesRRCGCI extends "Purchase Order Archives"
{
    layout
    {
        // Add changes to page layout here
    }

    actions
    {
        // Add changes to page actions here
    }

    //245 Certain User must have access only to PO for vendor K700074
    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
    begin
        UserSetup.SetRange("User ID", UserId);
        If UserSetup.FindFirst() then;

        IF UserSetup."Vendor No. for Purchase Filter" <> '' then begin
            Rec.FilterGroup(2);
            Rec.SetFilter("Buy-from Vendor No.", UserSetup."Vendor No. for Purchase Filter");
            Rec.FilterGroup(0);
        end;
    end;
}