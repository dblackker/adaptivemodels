# Adaptive Bike Pedal System

Open-source parametric adaptive bike pedal attachment for a 5-year-old child using a 16-inch wheel bike and kids size 13 shoes, with growth room toward kids size 1-2.

The project starts as a 3D-printable prototype, but the repo is structured like an early hardware product-development project: versioned CAD, measurement guidance, BOM, print settings, assembly steps, safety review notes, test plans, and manufacturing notes.

## Current Status

Early prototype. The v1 model is intended for fit checks, low-speed supervised testing, and iteration. It is not a certified bicycle, pediatric medical, or rehabilitation device.

## Who This Is For

This is for a parent, maker, engineer, PT/OT, adaptive cycling specialist, or small manufacturer exploring a child pedal attachment that helps keep a foot safely positioned on a standard child/BMX-style flat pedal without permanently modifying the bike.

## Problem It Solves

Some children need help keeping their feet planted on pedals. This design provides:

- A main foot platform
- Raised heel cup
- Curved rear heel cup with short side rails following both heel edges
- Adjustable hook-and-loop straps
- Configurable toe-out angle
- Standard hardware mounting slots
- Left/right mirrored outputs

The design is intentionally not a fully locked-in foot cage. Retention should support positioning while preserving an emergency release path.

## Repository Structure

- `cad/adaptive_pedal_v1.scad` - main parametric OpenSCAD model
- `cad/config_presets.scad` - example sizing presets and parameter sets
- `stl/` - exported STL files
- `docs/measurement_guide.md` - measurement workflow
- `docs/design_notes.md` - design rationale
- `docs/safety_and_risk_notes.md` - safety principles and risk register
- `docs/assembly_guide.md` - hardware and strap assembly steps
- `docs/print_settings.md` - material and print guidance
- `docs/test_plan.md` - staged validation checklist
- `docs/manufacturing_notes.md` - production and DFM considerations
- `hardware/bom.md` - bill of materials
- `iterations/v1_notes.md` - v1 design history and open questions
- `photos/` - build and test-fit photos

## Required Measurements

Collect these before printing:

- Shoe length
- Shoe width at the widest forefoot point
- Heel width
- Pedal platform length and width
- Pedal hole spacing or available strap paths
- Desired forefoot and midfoot strap locations
- Desired toe-out angle
- AFO or brace clearance, if applicable

See [docs/measurement_guide.md](docs/measurement_guide.md).

## Customize the Model

Open [cad/adaptive_pedal_v1.scad](cad/adaptive_pedal_v1.scad) in OpenSCAD and adjust the parameter block near the top:

```scad
shoe_length_mm = 205;
shoe_width_mm = 80;
heel_width_mm = 55;
growth_allowance_mm = 18;
toe_out_angle_degrees = 5;
left_or_right = "left";
```

Use [cad/config_presets.scad](cad/config_presets.scad) as a reference for alternate starting values.

## Export STL From OpenSCAD

GUI workflow:

1. Open `cad/adaptive_pedal_v1.scad`.
2. Press `F5` to preview.
3. Press `F6` to render.
4. Use `File > Export > Export as STL`.
5. Save the result under `stl/`, for example `stl/adaptive_pedal_v1_left.stl`.

Command-line workflow:

```bash
openscad -o stl/adaptive_pedal_v1_left.stl cad/adaptive_pedal_v1.scad
```

To export a right-side version, set `left_or_right = "right";` before rendering.

## Suggested Print Materials

- PETG for first prototypes
- ASA for stronger outdoor prototypes when the printer can handle it
- Nylon or fiber-reinforced nylon for later high-strength prototypes

Avoid PLA for real riding tests because heat, impact, and creep can reduce reliability.

See [docs/print_settings.md](docs/print_settings.md).

## Suggested Hardware

- Stainless M5 bolts
- Stainless M5 washers
- Stainless M5 nylock nuts
- Hook-and-loop straps
- Optional rubber or TPU grip pad
- Optional foam padding
- Optional medium-strength thread locker
- Optional edge trim

See [hardware/bom.md](hardware/bom.md).

## Safety Disclaimer

Prototype only until tested. Adult supervision is required. Inspect the part, straps, bolts, washers, and nuts before every ride. Avoid fully trapping the foot. Retention should help positioning but still allow emergency release. Stop use if cracks, deformation, rubbing, numbness, pain, pressure marks, or unusual riding behavior appear. Consult a PT/OT, adaptive cycling specialist, pediatric clinician, or bike fitter if possible.

## Roadmap

| Stage | Goal |
| --- | --- |
| v1 | Printable concept with curved heel cup, edge-following heel rails, diagonal heel strap slots, base strap slots, mounting slots, toe-out configuration, and risk/test documentation. |
| v2 | Improve fit from real measurements, refine strap geometry, add better edge rounding, and validate left/right exports. |
| v3 | Add sizing matrix, more pedal mounting patterns, stronger FEA/test rationale, and replaceable soft-contact parts. |
| Pilot | Produce repeatable small-batch prototypes with traceable hardware, inspection checklist, and documented failure testing. |
| Production concept | Evaluate injection molding, CNC, thermoforming, or hybrid manufacturing with standardized straps and hardware. |
