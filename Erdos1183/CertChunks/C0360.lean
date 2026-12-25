module

public import Erdos1183.CertCore

/-!
# Certificate chunk 360 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01011000100100` of word length 14: the colour-`false` ranks are the mask `14053` and the
colour-`true` ranks the mask `2330`.  It has 2 leaves, 1 nodes and depth 1.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 360: the subtree below the word `01011000100100`. -/
public def chunk360 : Cert :=
    (node
    (leaf (join 2 chain (join 3 chain (double 1 (join 1 chain (join 6 (double 3 chain) chain))))) chain)
    (leaf (join 2 chain (join 3 chain (double 1 (join 1 chain (double 3 chain))))) (join 1 chain (join 2 chain (join 1 chain (join 4 chain (double 3 chain)))))))

/-- **Chunk 360 passes the certificate test** at its node (word length 14, masks 14053 and
2330); kernel-evaluated. -/
theorem chunk360_ok : ok 14 14053 2330 chunk360 = true := by decide +kernel

/-- The depth of chunk 360: the longest branch below the root of the chunk has 1 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk360_depth : depth chunk360 = 1 := by decide +kernel

end Erdos1183.CertChunks
