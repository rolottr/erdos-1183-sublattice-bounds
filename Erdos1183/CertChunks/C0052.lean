module

public import Erdos1183.CertCore

/-!
# Certificate chunk 52 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001001110110101` of word length 15: the colour-`false` ranks are the mask `10523` and the
colour-`true` ranks the mask `22244`.  It has 8 leaves, 7 nodes and depth 5.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 52: the subtree below the word `001001110110101`. -/
public def chunk52 : Cert :=
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 3 chain (double 2 (double 2 chain))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (double 2 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 3 chain (join 4 (double 2 chain) chain)))))) (join 2 chain (double 5 (join 3 chain (join 4 (double 2 chain) chain))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 3 chain (double 2 chain)))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 3 chain (join 2 chain (join 3 chain (double 1 (double 1 chain))))))))) (join 2 chain (double 5 (join 3 chain (join 4 (double 2 chain) chain)))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 3 chain (join 2 chain (join 3 chain (double 1 chain)))))))) (join 2 chain (double 5 (join 3 chain (join 4 (double 2 chain) chain))))))
    (leaf chain (join 2 chain (join 3 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))
    (leaf chain (join 2 chain (double 5 (join 3 chain (join 4 (double 2 chain) chain))))))
    (leaf chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (double 2 (double 2 chain))))))))))

/-- **Chunk 52 passes the certificate test** at its node (word length 15, masks 10523 and
22244); kernel-evaluated. -/
theorem chunk52_ok : ok 15 10523 22244 chunk52 = true := by decide +kernel

/-- The depth of chunk 52: the longest branch below the root of the chunk has 5 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk52_depth : depth chunk52 = 5 := by decide +kernel

end Erdos1183.CertChunks
