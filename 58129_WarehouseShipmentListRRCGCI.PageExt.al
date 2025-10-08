pageextension 58129 WarehouseShipmentListRRCGCI extends "Warehouse Shipment List"
{
    layout
    {
        addlast(Control1)
        {
            //102 WS: Show Customer full name on list overview Commit
            field(CustomeNoRRCGCI; Rec.CustomeNoRRCGCI)
            {
                ApplicationArea = all;
            }
            field(CustomerNameRRCGCI; Rec.CustomerNameRRCGCI)
            {
                ApplicationArea = all;
            }
            field(SalesOrderNoRRCGCI; Rec.SalesOrderNoRRCGCI)
            {
                ApplicationArea = all;
            }
            field(ShiptoCodeRRCGCI; Rec.ShiptoCodeRRCGCI)
            {
                ApplicationArea = all;
            }
            field(ShiptoNameRRCGCI; Rec.ShiptoNameRRCGCI)
            {
                ApplicationArea = all;
            }
            field(ShiptoName2RRCGCI; rec.ShiptoName2RRCGCI)
            {
                ApplicationArea = all;
            }
            field(ShiptoAddress2RRCGCI; Rec.ShiptoAddress2RRCGCI)
            {
                ApplicationArea = all;
            }
            field(ShiptoAddressRRCGCI; Rec.ShiptoAddressRRCGCI)
            {
                ApplicationArea = all;
            }
            //102 WS: Show Customer full name on list overview Commit
            field(ShiptoCityRRCGCI; Rec.ShiptoCityRRCGCI)
            {
                ApplicationArea = all;
            }
            field(ShiptoPostCode; Rec.ShiptoPostCode)
            {
                ApplicationArea = all;
            }
            field(ShiptoCountryRegionCode; Rec.ShiptoCountryRegionCode)
            {
                ApplicationArea = all;
            }
            field(TourNoRRCGCI; Rec.TourNoRRCGCI)
            {
                ApplicationArea = all;
            }
            field(DayofloadingRRCGCI; Rec.DayofloadingRRCGCI)
            {
                ApplicationArea = all;
            }
            field(LoadingslotRRCGCI; Rec.LoadingslotRRCGCI)
            {
                ApplicationArea = all;
            }
            field(PickupbyRRCGCI; Rec.PickupbyRRCGCI)
            {
                ApplicationArea = all;
            }
            field(FixdateRRCGCI; Rec.FixdateRRCGCI)
            {
                ApplicationArea = all;
            }
            field(desireddeliverydate; Rec.desireddeliverydate)
            {
                ApplicationArea = all;
            }
            //404 Nachverfolgung von Buchungen im System
            field(SystemCreatedAt; rec.SystemCreatedAt)
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Created By"; GetUserID(Rec.SystemCreatedBy))
            {
                ApplicationArea = all;
                Caption = 'Created By';
                Editable = false;
            }
            //404 Nachverfolgung von Buchungen im System
        }
    }

    actions
    {
        modify(PreviewPosting)
        {
            trigger OnBeforeAction()
            var
                ItemJournal: Record "Item Journal Line";
                ItemJnlPost: Codeunit "Item Jnl.-Post";
            begin
                ItemJournal.Reset();
                ItemJournal.SetRange(WarehouseShipmentNoRRCGCI, Rec."No.");
                //ItemJournal.SetFilter(Quantity, '<>%1', 0);
                IF ItemJournal.FindSet() then
                    ItemJnlPost.Preview(ItemJournal);
            end;
        }
        // 860 Pallet invoicing
        modify("Post and Print")
        {
            trigger OnBeforeAction()
            var
                ItemJournal: Record "Item Journal Line";
                ItemJrnPost: Codeunit ItemJournalPost;
            begin
                //1069
                ItemJournal.Reset();
                ItemJournal.SetRange(WarehouseShipmentNoRRCGCI, Rec."No.");
                IF ItemJournal.FindSet() then
                    ItemJrnPost.Preview(ItemJournal);
                //1069
            end;
        }
        modify("Post Shipment")
        {
            trigger OnBeforeAction()
            var
                ItemJournal: Record "Item Journal Line";
                ItemJrnPost: Codeunit ItemJournalPost;
            begin
                //1069

                ItemJournal.Reset();
                ItemJournal.SetRange(WarehouseShipmentNoRRCGCI, Rec."No.");
                IF ItemJournal.FindSet() then
                    ItemJrnPost.Preview(ItemJournal);
                //1069
            end;
        }
        // 860 Pallet invoicing
    }

    procedure GetUserID(USertID: Guid): Text
    var
        user: Record User;
    begin
        IF user.Get(USertID) then
            exit(user."User Name");
    end;
}