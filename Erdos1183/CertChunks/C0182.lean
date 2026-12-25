module

public import Erdos1183.CertCore

/-!
# Certificate chunk 182 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0011010010000` of word length 13: the colour-`false` ranks are the mask `7891` and the
colour-`true` ranks the mask `300`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 182: the subtree below the word `0011010010000`. -/
public def chunk182 : Cert :=
    (leaf (join 1 chain (join 8 (double 3 chain) (double 1 (double 1 chain)))) chain)

/-- **Chunk 182 passes the certificate test** at its node (word length 13, masks 7891 and
300); kernel-evaluated. -/
theorem chunk182_ok : ok 13 7891 300 chunk182 = true := by decide +kernel

/-- The depth of chunk 182: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk182_depth : depth chunk182 = 0 := by decide +kernel

end Erdos1183.CertChunks
