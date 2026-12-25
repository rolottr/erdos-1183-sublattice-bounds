module

public import Erdos1183.CertCore

/-!
# Certificate chunk 455 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0110001001010` of word length 13: the colour-`false` ranks are the mask `5561` and the
colour-`true` ranks the mask `2630`.  It has 7 leaves, 6 nodes and depth 4.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 455: the subtree below the word `0110001001010`. -/
public def chunk455 : Cert :=
    (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (double 2 (double 2 chain)))))) chain)
    (node (leaf (double 5 (join 3 chain (join 4 (double 2 chain) chain))) chain) (node
    (leaf (join 3 chain (join 1 chain (double 3 (double 3 (double 3 chain))))) chain)
    (leaf (double 5 (join 3 chain (join 4 (double 2 chain) chain))) (join 1 chain (join 1 chain (join 4 chain (join 3 chain (join 2 chain (join 3 chain (double 1 chain)))))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (double 2 (double 2 chain)))))) (join 1 chain (join 1 chain (join 4 chain (join 3 chain (double 2 chain))))))
    (node
    (leaf (double 5 (join 3 chain (join 4 (double 2 chain) chain))) (join 1 chain (join 1 chain (join 4 chain (join 3 chain (join 4 (double 2 chain) chain))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (double 2 chain))))) (join 1 chain (join 1 chain (join 4 chain (join 3 chain (double 2 (double 2 chain))))))))))

/-- **Chunk 455 passes the certificate test** at its node (word length 13, masks 5561 and
2630); kernel-evaluated. -/
theorem chunk455_ok : ok 13 5561 2630 chunk455 = true := by decide +kernel

/-- The depth of chunk 455: the longest branch below the root of the chunk has 4 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk455_depth : depth chunk455 = 4 := by decide +kernel

end Erdos1183.CertChunks
