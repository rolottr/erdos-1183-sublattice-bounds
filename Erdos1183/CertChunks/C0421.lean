module

public import Erdos1183.CertCore

/-!
# Certificate chunk 421 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010110100011100100` of word length 18: the colour-`false` ranks are the mask `222117` and the
colour-`true` ranks the mask `40026`.  It has 11 leaves, 10 nodes and depth 4.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 421: the subtree below the word `010110100011100100`. -/
public def chunk421 : Cert :=
    (node (node
    (leaf (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain)))))))
    (node
    (leaf (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (double 2 (double 2 chain)))))))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain)))))))
    (node
    (leaf (join 2 chain (join 3 chain (double 4 (double 4 (double 4 chain))))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain)))))))
    (leaf (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 2 chain (double 1 chain)))))))) (join 1 chain (double 9 (join 2 chain (join 3 chain (join 4 chain (double 1 chain))))))))))
    (node (node
    (leaf (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 1 (double 3 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (double 3 chain))))))))
    (node
    (leaf (join 2 chain (join 3 chain (double 4 (double 4 (double 4 chain))))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 6 (double 3 chain) chain))))))))
    (leaf (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain)))))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (double 3 (double 3 chain)))))))))))
    (node (node
    (leaf (join 2 chain (join 3 chain (double 4 (double 4 (double 4 chain))))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 6 (double 3 chain) chain))))))))
    (leaf (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain)))))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))))))
    (node
    (leaf (join 2 chain (join 3 chain (double 4 (double 4 (double 4 chain))))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 6 (double 3 chain) (double 1 chain)))))))))
    (leaf (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain)))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 6 (double 3 chain) (double 1 (double 1 chain))))))))))))))

/-- **Chunk 421 passes the certificate test** at its node (word length 18, masks 222117 and
40026); kernel-evaluated. -/
theorem chunk421_ok : ok 18 222117 40026 chunk421 = true := by decide +kernel

/-- The depth of chunk 421: the longest branch below the root of the chunk has 4 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk421_depth : depth chunk421 = 4 := by decide +kernel

end Erdos1183.CertChunks
