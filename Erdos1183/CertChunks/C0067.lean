module

public import Erdos1183.CertCore

/-!
# Certificate chunk 67 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001010011100` of word length 12: the colour-`false` ranks are the mask `3179` and the
colour-`true` ranks the mask `916`.  It has 22 leaves, 21 nodes and depth 12.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 67: the subtree below the word `001010011100`. -/
public def chunk67 : Cert :=
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (double 1 chain))))) (join 2 chain (join 2 chain (join 3 chain (double 1 chain)))))
    (node (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 1 chain (join 2 chain (double 1 chain))))))) (join 2 chain (join 2 chain (double 4 (double 4 chain))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (double 3 chain))))) (join 2 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 3 chain))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (double 3 chain))))) (join 2 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 6 (double 3 chain) chain))))))
    (leaf (join 1 chain (join 4 (double 2 chain) chain)) (join 2 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 6 (double 3 chain) (double 1 chain))))))))))
    (node
    (leaf (double 5 (double 5 chain)) (join 2 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))
    (node
    (leaf (double 5 (double 5 chain)) (join 2 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))
    (node (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 1 chain (join 2 chain (join 4 chain (double 1 (double 1 chain))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 1 chain))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 1 chain (join 2 chain (join 4 chain (double 1 chain)))))))) (join 2 chain (join 2 chain (double 4 (double 4 (double 4 chain)))))))
    (node (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 14 (double 7 chain) (double 1 (double 1 chain)))))) (join 2 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 14 (double 7 chain) (double 1 chain))))) (join 2 chain (join 2 chain (join 3 chain (double 7 (join 2 (double 1 chain) chain)))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 14 (double 7 chain) chain)))) (join 2 chain (join 2 chain (join 3 chain (double 7 (join 2 (double 1 chain) (double 3 chain))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (double 7 chain)))) (join 2 chain (join 2 chain (join 3 chain (double 7 (join 2 (double 1 chain) chain)))))))
    (leaf (join 1 chain (join 4 (double 2 chain) chain)) (join 2 chain (join 2 chain (double 4 (double 4 (double 4 chain))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) chain)) (join 2 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (double 2 (double 2 chain)))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) chain)) (join 2 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 1 (double 1 chain)))))))))))))
    (node (node
    (leaf (double 5 (double 5 chain)) (join 2 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))
    (node
    (leaf (double 5 (double 5 chain)) (join 2 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 1 chain (double 3 chain)))))) (join 2 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 3 chain))))))
    (leaf (join 1 chain (join 4 (double 2 chain) chain)) (join 2 chain (join 2 chain (double 4 (double 4 chain))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) chain)) (join 2 chain (double 5 (join 2 chain (join 3 chain (double 1 chain)))))))))

/-- **Chunk 67 passes the certificate test** at its node (word length 12, masks 3179 and
916); kernel-evaluated. -/
theorem chunk67_ok : ok 12 3179 916 chunk67 = true := by decide +kernel

/-- The depth of chunk 67: the longest branch below the root of the chunk has 12 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk67_depth : depth chunk67 = 12 := by decide +kernel

end Erdos1183.CertChunks
