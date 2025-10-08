pageextension 58145 PurchaseInvoiceListRRCGCI extends "Purchase Invoices"
{
    layout
    {
        // Add changes to page layout here
    }

    actions
    {
        //805 Change log mgt merger by Masroor

        addlast("&Invoice")
        {
            action(ChangeLog)
            {
                ApplicationArea = All;
                Image = ChangeLog;
                Caption = 'Change Log';
                Enabled = rec."No." <> '';
                trigger OnAction()
                var
                    GenFunc: Codeunit "RRCG LOG Generic Function";
                begin
                    GenFunc.OpenChangeLog(38, 39, rec."No.");
                end;
            }
        }
        //805 Change log mgt merger by Masroor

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