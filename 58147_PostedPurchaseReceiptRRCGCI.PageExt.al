pageextension 58147 PostedPurchaseReceiptsRRCGCI extends "Posted Purchase Receipts"
{
    layout
    {
        //805 Auto Archive Extensio merger by Masroor
        addafter("Buy-from Vendor Name")
        {
            field("Vendor Shipment No."; Rec."Vendor Shipment No.")
            {
                ApplicationArea = all;
            }

        }
        //805 Auto Archive Extensio merger by Masroor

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
    //245 Certain User must have access only to PO for vendor K700074
}