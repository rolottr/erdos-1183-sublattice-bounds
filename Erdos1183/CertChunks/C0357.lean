module

public import Erdos1183.CertCore

/-!
# Certificate chunk 357 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010101` of word length 6: the colour-`false` ranks are the mask `21` and the
colour-`true` ranks the mask `42`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 357: the subtree below the word `010101`. -/
public def chunk357 : Cert :=
    (leaf (double 2 chain) (join 1 chain (double 2 chain)))

/-- **Chunk 357 passes the certificate test** at its node (word length 6, masks 21 and
42); kernel-evaluated. -/
theorem chunk357_ok : ok 6 21 42 chunk357 = true := by decide +kernel

/-- The depth of chunk 357: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk357_depth : depth chunk357 = 0 := by decide +kernel

end Erdos1183.CertChunks
