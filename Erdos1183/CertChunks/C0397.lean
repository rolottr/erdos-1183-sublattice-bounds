module

public import Erdos1183.CertCore

/-!
# Certificate chunk 397 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01011001011101` of word length 14: the colour-`false` ranks are the mask `4453` and the
colour-`true` ranks the mask `11930`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 397: the subtree below the word `01011001011101`. -/
public def chunk397 : Cert :=
    (leaf chain (join 1 chain (double 3 (double 3 (double 3 chain)))))

/-- **Chunk 397 passes the certificate test** at its node (word length 14, masks 4453 and
11930); kernel-evaluated. -/
theorem chunk397_ok : ok 14 4453 11930 chunk397 = true := by decide +kernel

/-- The depth of chunk 397: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk397_depth : depth chunk397 = 0 := by decide +kernel

end Erdos1183.CertChunks
