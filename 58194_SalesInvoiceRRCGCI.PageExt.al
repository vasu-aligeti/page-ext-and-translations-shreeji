pageextension 58194 SalesInvoiceRRCGCI extends "Sales Invoice"
{
    layout
    {
        //1406 ++
        addafter("Salesperson Code")
        {
            field("RRCG CI Salespeople Name"; Rec."RRCG CI Salespeople Name")
            {
                ApplicationArea = all;
            }
        }
        //1406 -- 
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
                    GetPelletSource: Page GetSourceILERRCGCI;
                begin
                    GetPelletSource.PassSalesInvoiceno(Rec."No.", Rec."Document Type");
                    GetPelletSource.LookupMode(true);
                    GetPelletSource.RunModal();
                end;
            }
        }
        //805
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
                    GenFunc.OpenChangeLog(36, 37, rec."No.");
                end;
            }
        }
        //805
    }
}