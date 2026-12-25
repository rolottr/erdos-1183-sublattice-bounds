module

public import Erdos1183.CertCore

/-!
# Certificate chunk 442 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010110111000111` of word length 15: the colour-`false` ranks are the mask `3621` and the
colour-`true` ranks the mask `29146`.  It has 12 leaves, 11 nodes and depth 6.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 442: the subtree below the word `010110111000111`. -/
public def chunk442 : Cert :=
    (node (node
    (leaf (double 5 (join 10 (double 5 chain) chain)) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 1 chain))))))))
    (node (node (node (node
    (leaf (join 2 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 (double 1 chain)))))))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 2 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 chain))))))) (join 1 chain (join 2 chain (double 4 (join 1 chain (double 4 (double 4 chain))))))))
    (node
    (leaf (double 5 (double 5 (double 5 chain))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 2 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))) (join 1 chain (join 2 chain (double 4 (join 1 chain (double 4 (double 4 chain)))))))))
    (leaf (join 2 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 2 (double 2 chain))))))))))
    (node (node (node
    (leaf (double 5 (double 5 (double 5 chain))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 2 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))) (join 1 chain (join 2 chain (double 4 (join 1 chain (double 4 (double 4 chain))))))))
    (node
    (leaf (double 5 (double 5 (double 5 chain))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (double 3 chain)))))))))
    (leaf (join 2 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))) (join 1 chain (join 2 chain (double 4 (join 1 chain (double 4 (double 4 chain)))))))))
    (leaf (join 2 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))) (join 1 chain (join 2 chain (double 4 (join 1 chain (join 8 (double 4 chain) (double 1 chain))))))))))
    (leaf (join 2 chain (join 3 chain (join 4 chain (double 1 chain)))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 1 (double 1 chain))))))))))

/-- **Chunk 442 passes the certificate test** at its node (word length 15, masks 3621 and
29146); kernel-evaluated. -/
theorem chunk442_ok : ok 15 3621 29146 chunk442 = true := by decide +kernel

/-- The depth of chunk 442: the longest branch below the root of the chunk has 6 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk442_depth : depth chunk442 = 6 := by decide +kernel

end Erdos1183.CertChunks
