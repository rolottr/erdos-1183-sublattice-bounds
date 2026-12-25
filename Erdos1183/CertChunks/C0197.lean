module

public import Erdos1183.CertCore

/-!
# Certificate chunk 197 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001101011001` of word length 12: the colour-`false` ranks are the mask `1619` and the
colour-`true` ranks the mask `2476`.  It has 78 leaves, 77 nodes and depth 20.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 197: the subtree below the word `001101011001`. -/
public def chunk197 : Cert :=
    (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))) (join 2 chain (double 3 (double 3 chain))))
    (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 2 (double 2 chain))))))) (join 2 chain (join 1 chain (double 4 (double 4 chain)))))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (double 4 (double 4 chain))))) (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) chain))))
    (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 1 (double 1 chain))))))))))) (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) chain))))
    (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 2 (double 2 chain)))))))))) (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) chain))))
    (node
    (leaf (join 1 chain (double 5 (join 3 chain (double 5 (double 5 chain))))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (double 7 chain))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (double 4 (double 4 (join 3 chain (double 4 chain))))))) (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) (join 1 chain (join 2 chain (join 4 chain (double 1 chain))))))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 1 chain)))))))))) (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) (join 1 chain (join 2 chain (join 4 chain (double 1 (double 1 chain)))))))))))))
    (node (node (node
    (leaf (join 1 chain (double 5 (join 3 chain (double 5 chain)))) (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) chain))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))))))) (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) (double 3 (double 3 chain)))))))
    (node
    (leaf (join 1 chain (double 5 (join 3 chain (double 5 chain)))) (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) chain))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))))))) (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) (double 3 (double 3 chain))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))))) (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) chain))))
    (node
    (leaf (join 1 chain (double 5 (join 3 chain (double 5 (double 5 chain))))) (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) (join 1 chain (join 2 chain (join 3 chain (double 1 chain))))))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) (join 1 chain (join 2 chain (join 3 chain (double 1 (double 1 chain)))))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (double 4 (double 4 chain))))) (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) (join 1 chain (double 2 chain))))))
    (node
    (leaf (join 1 chain (double 5 (join 3 chain (double 5 chain)))) (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) (join 1 chain (join 4 (double 2 chain) chain))))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) (join 1 chain (double 2 (double 2 chain))))))))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 1 chain))))))) (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) (double 1 chain))))))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (double 3 chain)))) (join 2 chain (double 3 (double 3 (double 3 chain))))))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (double 3 (double 3 chain))))) (join 2 chain (join 9 (double 3 (double 3 chain)) chain)))
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 2 chain)))))) (join 2 chain (join 9 (double 3 (double 3 chain)) (double 2 chain)))))
    (leaf chain (join 2 chain (double 3 (double 3 (double 3 chain))))))) (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 3 chain (double 1 (double 1 chain)))))))) (join 2 chain (join 9 (double 3 (double 3 chain)) chain)))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (double 4 (double 4 chain))))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 4 chain)))))
    (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 3 chain (double 2 (double 2 chain)))))))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 9 (double 4 chain) chain)))))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (double 4 (double 4 chain))))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 9 (double 4 chain) chain)))))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (double 3 (join 8 (double 4 chain) (double 3 chain)))))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 9 (double 4 chain) chain)))))
    (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 14 (double 3 (join 8 (double 4 chain) chain)) (double 2 chain))))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 9 (double 4 chain) (join 2 chain (join 1 chain (double 2 chain))))))))
    (node (node (node
    (leaf (join 1 chain (double 5 (join 3 chain (join 5 chain (join 1 chain (double 5 chain)))))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 9 (double 4 chain) (join 2 chain (join 1 chain (join 4 (double 2 chain) chain))))))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 10 (double 5 chain) chain)))))))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 9 (double 4 chain) (double 3 (join 2 chain (double 3 chain)))))))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (double 5 chain)))))))) (join 2 chain (double 5 (join 1 chain (join 8 (double 4 chain) chain))))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 14 (double 3 (join 8 (double 4 chain) chain)) chain)))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 9 (double 4 chain) (join 2 chain (join 1 chain (double 2 (double 2 chain))))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (double 3 (join 8 (double 4 chain) (double 3 chain)))))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 9 (double 4 chain) (double 3 chain))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 14 (double 3 (join 8 (double 4 chain) chain)) (join 4 chain (double 1 chain)))))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 9 (double 4 chain) (join 2 chain (join 1 chain (join 2 chain (double 1 chain)))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 14 (double 3 (join 8 (double 4 chain) chain)) (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 9 (double 4 chain) (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 14 (double 3 (join 8 (double 4 chain) chain)) (join 4 chain (join 1 chain (double 2 (double 2 chain)))))))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 9 (double 4 chain) (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 14 (double 3 (join 8 (double 4 chain) chain)) (join 4 chain (join 1 chain (join 2 chain (double 1 chain)))))))) (join 2 chain (double 5 (join 1 chain (join 8 (double 4 chain) (double 5 (double 5 chain)))))))))
    (node
    (leaf (join 1 chain (double 5 (join 3 chain (join 5 chain (join 1 chain (double 5 (double 5 chain))))))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 9 (double 4 chain) (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain))))))))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 14 (double 3 (join 8 (double 4 chain) chain)) chain)))) (join 2 chain (join 9 (double 3 (double 3 chain)) (double 7 (join 1 chain (join 4 chain (join 6 (double 3 chain) chain)))))))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 14 (double 3 (join 8 (double 4 chain) chain)) chain)))) (join 2 chain (double 5 (join 1 chain (join 8 (double 4 chain) (double 5 chain)))))))
    (node (node (node
    (leaf (join 1 chain (double 5 (join 3 chain (join 5 chain (join 1 chain (double 5 (double 5 chain))))))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 9 (double 4 chain) (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 14 (double 3 (join 8 (double 4 chain) chain)) (double 4 chain))))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 9 (double 4 chain) (join 2 chain (double 4 (double 4 chain)))))))))
    (node
    (leaf (join 1 chain (double 5 (join 3 chain (join 5 chain (join 1 chain (double 5 (double 5 chain))))))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 9 (double 4 chain) (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 14 (double 3 (join 8 (double 4 chain) chain)) chain)))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 9 (double 4 chain) (join 2 chain (double 4 (double 4 chain))))))))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 14 (double 3 (join 8 (double 4 chain) chain)) chain)))) (join 2 chain (double 5 (join 1 chain (join 8 (double 4 chain) (join 5 chain (join 2 chain (join 3 chain (double 1 chain))))))))))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 14 (double 3 (join 8 (double 4 chain) chain)) chain)))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 9 (double 4 chain) (join 2 chain (join 1 chain (double 2 (double 2 chain))))))))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (double 3 (join 8 (double 4 chain) chain))))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 9 (double 4 chain) (join 2 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (double 4 (double 4 chain))))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 9 (double 4 chain) (join 2 chain (double 1 chain)))))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 9 (double 4 chain) (join 2 chain (double 1 (double 1 chain))))))))))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 3 chain (double 1 chain))))))) (join 2 chain (double 5 (join 1 chain (join 8 (double 4 chain) chain)))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (double 4 (double 4 chain))))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 4 chain)))))
    (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 3 chain)))))) (join 2 chain (join 9 (double 3 (double 3 chain)) (join 1 chain (double 3 chain)))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 3 chain)))))) (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 8 (double 4 chain) (double 2 (double 2 chain)))))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 8 (double 4 chain) chain)))))
    (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 3 (join 6 (double 3 chain) chain))))))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 8 (double 4 chain) chain)))))
    (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 3 (double 3 (double 3 chain)))))))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 8 (double 4 chain) chain)))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 3 (double 3 chain))))))) (join 2 chain (double 5 (double 5 (double 5 chain))))))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 8 (double 4 chain) (double 2 chain))))) (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 3 (double 3 chain))))))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 8 (double 4 chain) chain)))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 8 (double 4 chain) chain)))) (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (double 4 chain)))) (join 2 chain (join 1 chain (double 4 (double 4 chain)))))))
    (leaf chain (join 2 chain (double 3 (double 3 (double 3 chain)))))) (node (node
    (leaf (join 1 chain (double 5 chain)) (join 2 chain (join 9 (double 3 (double 3 chain)) (double 1 chain))))
    (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (double 1 (double 1 chain))))))))) (join 2 chain (join 9 (double 3 (double 3 chain)) (join 2 (double 1 chain) chain))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (double 1 chain)))))))) (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))
    (node (node (node
    (leaf (join 1 chain (join 18 (double 5 (join 3 chain (double 5 chain))) (double 1 chain))) (join 2 chain (join 9 (double 3 (double 3 chain)) (join 2 (double 1 chain) chain))))
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (double 3 chain))))))) (join 2 chain (join 9 (double 3 (double 3 chain)) (join 1 chain (double 3 (double 3 chain)))))))
    (node
    (leaf (join 1 chain (double 5 (join 3 chain (join 10 (double 5 chain) chain)))) (join 2 chain (join 9 (double 3 (double 3 chain)) (join 2 (double 1 chain) chain))))
    (leaf (join 1 chain (double 5 (join 3 chain (double 5 chain)))) (join 2 chain (join 9 (double 3 (double 3 chain)) (join 1 chain (double 3 (double 3 chain))))))))
    (leaf chain (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))
    (leaf chain (join 2 chain (join 9 (double 3 (double 3 chain)) (double 2 (double 2 chain))))))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (double 4 (double 4 chain))))) (join 2 chain (join 1 chain (double 4 (double 4 chain)))))
    (node
    (leaf (join 1 chain (double 5 (join 3 chain (double 5 chain)))) (join 2 chain (join 1 chain (join 13 (double 4 (double 4 chain)) chain))))
    (leaf chain (join 2 chain (join 1 chain (double 4 (double 4 chain)))))))
    (leaf chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 1 (double 4 chain)))))))))
    (leaf chain (join 2 chain (double 3 (double 3 (double 3 chain))))))))

/-- **Chunk 197 passes the certificate test** at its node (word length 12, masks 1619 and
2476); kernel-evaluated. -/
theorem chunk197_ok : ok 12 1619 2476 chunk197 = true := by decide +kernel

/-- The depth of chunk 197: the longest branch below the root of the chunk has 20 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk197_depth : depth chunk197 = 20 := by decide +kernel

end Erdos1183.CertChunks
