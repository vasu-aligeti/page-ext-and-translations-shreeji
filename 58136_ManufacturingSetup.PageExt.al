pageextension 58136 ManufacturingSetupStanglag extends "Manufacturing Setup"
{
    layout
    {
        addlast(Planning)
        {
            //250 Populate location code automatically for all production orders
            field("Location Code"; rec."Location Code")
            {
                ApplicationArea = all;
            }
            //250 Populate location code automatically for all production orders
        }
    }

    actions
    {
        // Add changes to page actions here
    }
}