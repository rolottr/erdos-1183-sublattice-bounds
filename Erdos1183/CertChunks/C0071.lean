module

public import Erdos1183.CertCore

/-!
# Certificate chunk 71 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0010101` of word length 7: the colour-`false` ranks are the mask `43` and the
colour-`true` ranks the mask `84`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 71: the subtree below the word `0010101`. -/
public def chunk71 : Cert :=
    (leaf (join 1 chain (double 2 chain)) (join 2 chain (double 2 chain)))

/-- **Chunk 71 passes the certificate test** at its node (word length 7, masks 43 and
84); kernel-evaluated. -/
theorem chunk71_ok : ok 7 43 84 chunk71 = true := by decide +kernel

/-- The depth of chunk 71: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk71_depth : depth chunk71 = 0 := by decide +kernel

end Erdos1183.CertChunks
