pageextension 58161 PostedWarehouseShipmentRRCGCI extends "Posted Whse. Shipment"
{
    layout
    {
        addlast(General)
        {
            field(FreeText; rec.FreeText)
            {
                ApplicationArea = all;
            }
        }
    }

    actions
    {
        // Add changes to page actions here
    }
}