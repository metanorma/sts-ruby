# NISO STS 1.2 Extended MathML 3 XSD

- Release: ANSI/NISO Z39.102-2022, NISO STS Version 1.2, Extended tag set
  with MathML 3 (XSD), dated October 2022.
- Source: https://www.niso-sts.org/downloadables/XSDs/v1-2/NISO-STS-extended-1-2-MathML3-XSD.zip
- Vendored: 2026-12-07 (commit e8fdf41), with NISO's file names and folder
  layout so the relative `schemaLocation`s resolve offline.
- Local changes: two fixes needed to compile, described in `PATCH-NOTE.md`.

The 1.0 copy in `../NISO-STS-extended-1-MathML3-XSD/` is left unchanged;
metanorma-iso loads it by path.

Specs validate against this copy through `StsSchemas.niso_sts_v2022`
(`spec/support/schemas.rb`) and the `be_valid_niso_sts` matcher
(`spec/support/niso_sts_schema.rb`).

## Licence

Notice as given in `NISO-STS-extended-1-mathml3.xsd` (the same terms as the
1.0 copy):

> Copyright © 2017, 2022 by ISO, the American Society of Mechanical
> Engineers (ASME), ASTM International, Mulberry Technologies, Inc., and the
> National Information Standards Organization. This work is made available
> under a Creative Commons Attribution-ShareAlike 4.0 International License:
> http://creativecommons.org/licenses/by-sa/4.0/
