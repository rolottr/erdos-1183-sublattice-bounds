module

public import Erdos1183.CertCore

/-!
# Certificate chunk 456 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01100010010110` of word length 14: the colour-`false` ranks are the mask `9657` and the
colour-`true` ranks the mask `6726`.  It has 5 leaves, 4 nodes and depth 3.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 456: the subtree below the word `01100010010110`. -/
public def chunk456 : Cert :=
    (node (node (node
    (leaf (join 3 chain (join 1 chain (double 3 (double 3 (double 3 chain))))) chain)
    (leaf (join 3 chain (join 1 chain (join 9 (double 3 chain) (double 1 chain)))) (join 1 chain (double 5 (double 5 chain)))))
    (leaf (join 3 chain (join 1 chain (join 9 (double 3 chain) chain))) (join 1 chain (join 1 chain (join 4 chain (double 3 (double 3 chain)))))))
    (node
    (leaf (double 5 (double 5 chain)) (join 1 chain (join 1 chain (join 4 chain (double 3 chain)))))
    (leaf (join 3 chain (join 1 chain (double 3 chain))) (join 1 chain (join 1 chain (join 4 chain (double 3 chain)))))))

/-- **Chunk 456 passes the certificate test** at its node (word length 14, masks 9657 and
6726); kernel-evaluated. -/
theorem chunk456_ok : ok 14 9657 6726 chunk456 = true := by decide +kernel

/-- The depth of chunk 456: the longest branch below the root of the chunk has 3 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk456_depth : depth chunk456 = 3 := by decide +kernel

end Erdos1183.CertChunks
