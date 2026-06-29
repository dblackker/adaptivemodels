# Manufacturing Notes

## Prototype vs Production Product

The 3D-printed v1 part is useful for shape, fit, strap placement, and early supervised testing. A production product would need stronger material validation, controlled manufacturing, repeatable inspection, labeling, instructions for use, and more formal risk management.

## Injection Molding Considerations

A molded version would likely need:

- More consistent wall thickness
- Draft angles
- Moldable ribs instead of thick solid walls
- Larger real fillets
- Controlled strap anchor geometry
- Molded or inserted strap anchor boss with defined washer/bearing surface
- Mold-flow review
- Avoidance of sink marks around thick areas
- Material selection for outdoor UV, impact, and fatigue

## CNC or Thermoformed Alternatives

CNC machining could work for small-batch plates using nylon, HDPE, acetal, or aluminum with soft-touch inserts. Thermoforming may work for heel cups or shoe cradles but would need a separate mounting plate and strap system.

## Hardware Standardization

Standardize around a small number of hardware sizes. M5 stainless bolts, washers, and nylock nuts are a practical starting point, but production versions should verify:

- Bolt length range
- Washer outside diameter
- Corrosion resistance
- Torque guidance
- Replacement availability

## Tolerance Stack-Up

Account for:

- Shoe size variation
- Seasonal shoes
- AFO or brace bulk
- Print shrinkage and slicer compensation
- Pedal hole variation
- Strap thickness variation
- Washer and bolt head clearance

Slots are used in v1 because exact pedal dimensions should not be assumed.

## Strap Supplier Considerations

Straps should be replaceable, washable, and available in consistent widths. Future versions should consider:

- Sewn pull tabs
- Color-coded sizes
- Soft side orientation
- Hook placement away from skin
- Abrasion testing
- UV and water exposure

## Pediatric Sizing Matrix

Future sizing should be based on measured shoe envelopes, not nominal shoe sizes. Candidate matrix:

| Size | Shoe Length Range | Shoe Width Range | Notes |
| --- | --- | --- | --- |
| Small | 185-205 mm | 68-82 mm | Current kids 12-13 target. |
| Medium | 205-225 mm | 75-90 mm | Growth toward kids 1-2. |
| Large | 225-245 mm | 82-98 mm | Future larger child size. |

## Labeling and Traceability Ideas

For small-batch production, mark each part with:

- Version
- Left/right side
- Size class
- Material
- Batch or print date
- Inspection status
- Maximum intended rider weight if validated
