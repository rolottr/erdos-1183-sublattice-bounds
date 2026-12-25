module

public import Erdos1183.CertCore

/-!
# Certificate chunk 505 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`011001101001` of word length 12: the colour-`false` ranks are the mask `1689` and the
colour-`true` ranks the mask `2406`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 505: the subtree below the word `011001101001`. -/
public def chunk505 : Cert :=
    (leaf chain (join 1 chain (join 1 chain (double 3 (double 3 chain)))))

/-- **Chunk 505 passes the certificate test** at its node (word length 12, masks 1689 and
2406); kernel-evaluated. -/
theorem chunk505_ok : ok 12 1689 2406 chunk505 = true := by decide +kernel

/-- The depth of chunk 505: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk505_depth : depth chunk505 = 0 := by decide +kernel

end Erdos1183.CertChunks
