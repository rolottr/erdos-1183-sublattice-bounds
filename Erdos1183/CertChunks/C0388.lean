module

public import Erdos1183.CertCore

/-!
# Certificate chunk 388 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01011001001` of word length 11: the colour-`false` ranks are the mask `869` and the
colour-`true` ranks the mask `1178`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 388: the subtree below the word `01011001001`. -/
public def chunk388 : Cert :=
    (leaf (join 2 chain (double 3 chain)) (join 1 chain (double 3 (double 3 chain))))

/-- **Chunk 388 passes the certificate test** at its node (word length 11, masks 869 and
1178); kernel-evaluated. -/
theorem chunk388_ok : ok 11 869 1178 chunk388 = true := by decide +kernel

/-- The depth of chunk 388: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk388_depth : depth chunk388 = 0 := by decide +kernel

end Erdos1183.CertChunks
