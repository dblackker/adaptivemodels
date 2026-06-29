# Measurement Guide

Measure the actual shoe, pedal, and child setup. Shoe-size charts are not accurate enough for a safety-related adaptive part.

Record all measurements in millimeters.

## Shoe Length

1. Put the child in the shoe they will ride with.
2. Place the shoe on paper.
3. Mark the back of the heel and the front of the longest toe area.
4. Measure the outside shoe length.
5. Add growth and clearance with `growth_allowance_mm`, not by guessing a larger shoe size.

Use this for `shoe_length_mm`.

## Shoe Width

1. Measure the widest outside forefoot width.
2. Measure the shoe while it is worn or firmly filled.
3. Add enough clearance that the shoe can enter and release without binding.

Use this for `shoe_width_mm`.

## Heel Width

1. Measure the outside heel width near the back of the shoe.
2. Add clearance for socks, shoe variation, and release.
3. Keep the heel cup guiding, not clamping.

Use this for `heel_width_mm`.

## Pedal Platform Dimensions

Measure:

- Pedal length
- Pedal width
- Pedal thickness
- Any raised pins or molded traction features
- Available flat contact area
- Clearance from pedal to crank arm
- Clearance through a full crank rotation

The printed attachment should not rub the crank, frame, ground, or the child's other foot.

## Pedal Hole Spacing

If the pedal has usable holes:

1. Measure center-to-center spacing across the pedal.
2. Confirm whether holes are open through the pedal or blind.
3. Confirm bolt access from both sides.
4. Confirm washers and nuts can seat without interfering with pedal rotation.

Use this for `pedal_mount_hole_spacing_mm`. If the pedal has no useful holes, plan a strap-around-pedal mounting method for a future iteration.

## Desired Strap Locations

For v1, start with two strap zones:

- Forefoot strap: behind the toes, across the ball of the foot
- Midfoot strap: across the instep

Avoid strap pressure over toes, circulation-sensitive areas, or brace pressure points. Confirm the straps can be replaced without reprinting the part.

## Toe-Out Angle

Toe-out angle is the outward rotation of the foot compared with the bicycle centerline.

1. Have the child stand naturally in riding shoes.
2. Place tape on the floor as a straight reference line.
3. Mark the shoe centerline from heel center to toe center.
4. Measure the angle between the reference line and the shoe centerline.
5. Start with a small correction, such as 3-5 degrees.

Use `toe_out_angle_degrees = 0` for the first fit check if you are unsure. Do not force the foot into a straight position without clinical guidance.

## AFO Clearance If Applicable

If the child uses an AFO, SMO, orthotic insert, or brace:

- Measure the shoe with the brace installed.
- Measure any ankle or heel protrusions that may contact the heel cup.
- Check strap routing around brace edges.
- Confirm no hard plastic brace edge is driven into the foot by the pedal attachment.
- Add clearance before printing.

## Measurement Record Template

| Measurement | Value |
| --- | --- |
| Shoe length |  |
| Shoe forefoot width |  |
| Heel width |  |
| Pedal length |  |
| Pedal width |  |
| Pedal hole spacing |  |
| Forefoot strap location from heel |  |
| Midfoot strap location from heel |  |
| Toe-out angle |  |
| AFO/brace clearance notes |  |

