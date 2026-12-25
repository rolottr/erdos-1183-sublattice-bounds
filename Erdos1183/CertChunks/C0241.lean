module

public import Erdos1183.CertCore

/-!
# Certificate chunk 241 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010000` of word length 6: the colour-`false` ranks are the mask `61` and the
colour-`true` ranks the mask `2`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 241: the subtree below the word `010000`. -/
public def chunk241 : Cert :=
    (leaf (join 2 chain (double 1 (double 1 chain))) chain)

/-- **Chunk 241 passes the certificate test** at its node (word length 6, masks 61 and
2); kernel-evaluated. -/
theorem chunk241_ok : ok 6 61 2 chunk241 = true := by decide +kernel

/-- The depth of chunk 241: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk241_depth : depth chunk241 = 0 := by decide +kernel

end Erdos1183.CertChunks
