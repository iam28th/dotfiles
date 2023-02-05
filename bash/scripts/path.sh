#!/bin/bash
echo -e ${PATH//:/\\n}

# / means replace
# // (two of /) means "every occurance"
# of :
# with \\n  (need to backslash the backslash)
