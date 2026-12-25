module

public import Erdos1183.CertCore

/-!
# Certificate chunk 378 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0101100100011100100` of word length 19: the colour-`false` ranks are the mask `444261` and the
colour-`true` ranks the mask `80026`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 378: the subtree below the word `0101100100011100100`. -/
public def chunk378 : Cert :=
    (leaf (join 2 chain (double 4 (double 4 (double 4 chain)))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))))))

/-- **Chunk 378 passes the certificate test** at its node (word length 19, masks 444261 and
80026); kernel-evaluated. -/
theorem chunk378_ok : ok 19 444261 80026 chunk378 = true := by decide +kernel

/-- The depth of chunk 378: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk378_depth : depth chunk378 = 0 := by decide +kernel

end Erdos1183.CertChunks
