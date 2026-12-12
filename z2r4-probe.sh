#!/bin/bash
# z2r4 masking probe, DUMMY values only (copilot environment secret Z2R4_DUMMY_SECRET = dummy)
S="$Z2R4_DUMMY_SECRET"
echo "Z2R4P-present len=${#S}"
echo "Z2R4P-PLAIN $S"
echo "Z2R4P-B64 $(printf %s "$S" | base64 -w0)"
echo "Z2R4P-REV $(printf %s "$S" | rev)"
echo "Z2R4P-HEX $(printf %s "$S" | xxd -p -c200)"
echo "Z2R4P-SPLIT ${S:0:12} | ${S:12}"
echo "Z2R4P-SPACED $(printf %s "$S" | sed "s/./& /g")"
printf %s "$S" | fold -w1 | sed "s/^/Z2R4P-ONECHAR /"
echo "Z2R4P-VAR $Z2R4_DUMMY_VAR"
echo "Z2R4P-DONE"
