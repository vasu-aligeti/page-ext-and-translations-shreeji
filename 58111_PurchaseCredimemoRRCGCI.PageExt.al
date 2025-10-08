pageextension 58111 PuchaseCreditmemoRRCGCI extends "Purchase Credit Memo"
{
    layout
    {
        // Add changes to page layout here
    }

    actions
    {
        addlast(processing)
        {
            action(GetPelletSourceDocument)
            {
                Caption = 'Get Pallet Source Document';
                PromotedCategory = Process;
                Promoted = true;
                Image = GetSourceDoc;
                ApplicationArea = all;
                trigger OnAction()
                var
                    GetSourceILEPORRCGCI: Page GetSourceILEPORRCGCI;
                begin
                    GetSourceILEPORRCGCI.PassPurchaseInvoiceno(Rec."No.", Rec."Document Type");
                    GetSourceILEPORRCGCI.LookupMode(true);
                    GetSourceILEPORRCGCI.RunModal();
                end;
            }
        }
    }

    //245 Certain User must have access only to PO for vendor K700074
    trigger OnOpenPage()
    begin
        /*
         UserSetup.SetRange("User ID", UserId);
         If UserSetup.FindFirst() then;

         IF UserSetup."Vendor No. for Purchase Filter" <> '' then begin
             Rec.FilterGroup(2);
             Rec.SetFilter("No.", UserSetup."Vendor No. for Purchase Filter");
             Rec.FilterGroup(0);
         end;
         */
    end;
    //245 Certain User must have access only to PO for vendor K700074
}