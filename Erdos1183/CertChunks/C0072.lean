module

public import Erdos1183.CertCore

/-!
# Certificate chunk 72 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0010110000` of word length 10: the colour-`false` ranks are the mask `971` and the
colour-`true` ranks the mask `52`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 72: the subtree below the word `0010110000`. -/
public def chunk72 : Cert :=
    (leaf (join 1 chain (join 2 chain (join 3 chain (double 1 (double 1 chain))))) chain)

/-- **Chunk 72 passes the certificate test** at its node (word length 10, masks 971 and
52); kernel-evaluated. -/
theorem chunk72_ok : ok 10 971 52 chunk72 = true := by decide +kernel

/-- The depth of chunk 72: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk72_depth : depth chunk72 = 0 := by decide +kernel

end Erdos1183.CertChunks
