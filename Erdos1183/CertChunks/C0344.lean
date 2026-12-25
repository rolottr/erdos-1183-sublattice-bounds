module

public import Erdos1183.CertCore

/-!
# Certificate chunk 344 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01001110110101` of word length 14: the colour-`false` ranks are the mask `5261` and the
colour-`true` ranks the mask `11122`.  It has 7 leaves, 6 nodes and depth 4.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 344: the subtree below the word `01001110110101`. -/
public def chunk344 : Cert :=
    (node (node (node
    (leaf (join 2 chain (join 1 chain (join 4 chain (join 3 chain (double 2 (double 2 chain)))))) (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (double 2 chain)))))))
    (leaf (join 2 chain (join 1 chain (join 4 chain (join 3 chain (join 4 (double 2 chain) chain))))) (join 1 chain (double 5 (join 3 chain (join 4 (double 2 chain) chain))))))
    (leaf (join 2 chain (join 1 chain (join 4 chain (join 3 chain (double 2 chain))))) (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))
    (node (node (node
    (leaf (join 2 chain (join 1 chain (join 4 chain (join 3 chain (join 2 chain (join 3 chain (double 1 chain))))))) (join 1 chain (double 5 (join 3 chain (join 4 (double 2 chain) chain)))))
    (leaf chain (join 1 chain (join 3 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))
    (leaf chain (join 1 chain (double 5 (join 3 chain (join 4 (double 2 chain) chain))))))
    (leaf chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (double 2 (double 2 chain))))))))))

/-- **Chunk 344 passes the certificate test** at its node (word length 14, masks 5261 and
11122); kernel-evaluated. -/
theorem chunk344_ok : ok 14 5261 11122 chunk344 = true := by decide +kernel

/-- The depth of chunk 344: the longest branch below the root of the chunk has 4 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk344_depth : depth chunk344 = 4 := by decide +kernel

end Erdos1183.CertChunks
