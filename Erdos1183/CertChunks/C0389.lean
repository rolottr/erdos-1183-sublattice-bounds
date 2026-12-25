module

public import Erdos1183.CertCore

/-!
# Certificate chunk 389 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010110010100` of word length 12: the colour-`false` ranks are the mask `3429` and the
colour-`true` ranks the mask `666`.  It has 158 leaves, 157 nodes and depth 28.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 389: the subtree below the word `010110010100`. -/
public def chunk389 : Cert :=
    (node (leaf (join 2 chain (join 3 chain (join 1 chain (double 2 (double 2 chain))))) chain)
    (node (node (leaf (join 2 chain (double 3 (double 3 (double 3 chain)))) chain)
    (leaf (join 2 chain (double 3 (join 6 (double 3 chain) chain))) (join 1 chain (join 2 chain (join 1 chain (double 5 chain))))))
    (node (leaf (join 2 chain (double 3 (double 3 (double 3 chain)))) chain) (node (node
    (leaf (double 5 (double 5 chain)) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (double 1 chain))))))))
    (node (node (node (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (double 1 (double 1 chain)))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (double 2 (double 2 chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))
    (node (node (node (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 1 (double 1 chain)))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (double 4 (double 4 chain)))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 1 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 5 chain))))))))))))
    (node (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (double 4 (double 4 chain)))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 4 (join 3 chain (double 4 chain)))))))))
    (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (double 4 (double 4 (double 4 chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 15 (double 4 (join 3 chain (double 4 chain))) chain)))))))
    (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 15 (double 4 (join 3 chain (double 4 chain))) chain)))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 4 (join 3 chain (double 4 (double 4 chain)))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 4 (join 3 chain (join 8 (double 4 chain) chain)))))))))))
    (node (node (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 7 (join 2 chain (join 1 chain (join 4 chain (join 2 chain (double 1 chain)))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))
    (node (node (node (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 8 (double 3 chain) (double 1 (double 1 chain)))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 (double 3 chain)))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 7 (double 7 chain)))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 5 (double 5 chain)))))))))))
    (node (node (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 8 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (double 1 chain))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 4 chain (double 1 chain)))))))))))))))
    (node (node (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (double 9 (join 4 (double 2 chain) (join 5 chain (join 3 chain (join 1 chain (join 5 chain (join 1 chain (join 2 chain (double 1 chain)))))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 8 (double 3 chain) (join 2 (double 1 chain) chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 6 (double 6 (double 6 chain))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 8 (double 3 chain) (join 2 (double 1 chain) chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (double 7 (double 7 (join 2 chain (double 7 chain))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 8 (double 3 chain) (join 2 (double 1 chain) chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 5 (double 5 (double 5 chain))))))))))))))
    (node (node (node (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 8 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 (double 1 chain))))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 8 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 chain)))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 6 (double 6 (double 6 chain))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 8 (double 3 chain) (join 2 (double 1 chain) chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (double 7 (double 7 (join 2 chain (double 7 chain))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 8 (double 3 chain) (join 2 (double 1 chain) chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 5 (double 5 (double 5 chain)))))))))))))
    (node (node (node (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 28 (double 7 (double 7 chain)) (double 1 (double 1 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 28 (double 7 (double 7 chain)) (double 1 chain)))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 5 (join 10 (double 5 chain) (double 4 chain)))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 28 (double 7 (double 7 chain)) chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 6 (double 6 (double 6 chain))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 7 (double 7 chain)))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (double 7 (double 7 (join 2 chain (double 7 chain))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 8 (double 3 chain) (join 2 (double 1 chain) chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 5 (double 5 (double 5 chain)))))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 8 (double 3 chain) (double 1 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 4 chain (double 1 (double 1 chain))))))))))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 3 (double 3 chain)))))))))))))
    (node (node (node (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 7 (double 7 chain)))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 2 (double 2 (double 2 chain))))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 7 (double 7 chain)))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (double 7 (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 5 chain)))))))))))))
    (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 5 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (double 5 chain))))))))))))
    (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (double 3 (join 3 chain (join 2 chain (double 3 chain))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 10 (double 5 chain) chain))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 21 (double 7 (double 7 chain)) chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 5 (double 5 chain))))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 7 (double 7 chain)))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (double 2 (double 7 (double 7 chain)))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 3 (double 3 chain))))))))))))))
    (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (double 7 (double 7 chain))))))))))
    (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 7 (join 2 chain (join 1 chain (join 4 chain (double 2 chain))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (double 2 chain))))))))))))
    (node (node (node (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (double 1 (double 1 chain)))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))))
    (node (node (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 (join 3 chain (double 1 chain)))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))))
    (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (double 2 (join 2 chain (double 5 (double 5 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))))
    (node (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 7 (double 7 (double 7 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))))
    (node (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 7 (double 7 (double 7 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (double 5 (double 5 chain)))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (double 4 (double 4 chain))))))))))))))))
    (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 7 (double 7 (double 7 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (double 7 (double 7 (join 2 chain (double 7 chain)))))))))
    (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 (double 4 chain))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 30 (double 7 (double 7 (join 2 chain (double 7 chain)))) chain))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 25 (double 2 (join 2 chain (double 7 (double 7 chain)))) chain)))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 3 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))))))))))
    (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 7 (double 7 (double 7 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 3 chain (double 1 chain))))))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 25 (double 2 (join 2 chain (double 7 (double 7 chain)))) chain)))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 3 chain (double 1 (double 1 chain)))))))))))))))))))))
    (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (double 2 (join 2 chain (join 10 (double 5 chain) (double 2 chain))))))) (join 1 chain (join 2 chain (double 9 (join 1 chain (join 3 chain (join 5 chain (join 4 (double 2 chain) chain))))))))
    (node (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 7 (join 16 (double 2 (double 7 chain)) chain)))))) (join 1 chain (join 2 chain (join 29 (double 9 (join 1 chain (join 3 chain (join 5 chain (join 4 (double 2 chain) chain))))) chain))))
    (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 7 (double 7 (double 7 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 5 (double 5 chain)))))))))))
    (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 3 (double 3 chain))))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (double 3 chain)))))))))))))))
    (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 7 (double 7 (double 7 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 19 (double 5 (double 5 chain)) (double 1 chain)))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 7 (join 16 (double 2 (double 7 chain)) chain)))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 19 (double 5 (double 5 chain)) (double 1 (double 1 chain))))))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (double 2 (join 2 chain (double 7 (double 7 chain))))))) (join 1 chain (join 2 chain (double 9 (join 1 chain (join 3 chain (double 9 (join 5 chain (double 2 chain))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (double 1 chain))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 5 (double 5 chain)))))))))))))
    (node (node (node (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 3 (double 3 chain))))))))))))
    (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 2 (double 2 chain))))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (double 4 (double 4 chain)))))))))))))
    (node (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 (double 4 chain))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 12 (double 4 (double 4 chain)) chain))))))))))))
    (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (double 5 (double 5 (double 5 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 12 (double 4 (double 4 chain)) chain))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 1 chain))))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 12 (double 4 (double 4 chain)) (double 1 chain))))))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 chain)))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 3 (double 3 (double 3 chain))))))))))))))
    (node (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 (double 3 chain))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain)))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 2 chain)))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (double 2 chain)))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 3 (double 3 (double 3 chain)))))))))))))))
    (node (node (node (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 25 (double 9 (join 4 (double 2 chain) chain)) (double 1 (double 1 chain)))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain)))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 25 (double 9 (join 4 (double 2 chain) chain)) (double 1 chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 4 (double 5 chain))))))))))))
    (node (node (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 (double 4 chain))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (double 4 chain)))))))))))))
    (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (double 5 (double 5 (double 5 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (join 1 chain (double 3 chain)))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 3 chain)))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))))))))))
    (node (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (double 5 (double 5 (double 5 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 8 (double 4 chain) chain)))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 8 (double 4 chain) (double 2 chain))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))))))))))
    (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (double 5 (double 5 (double 5 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 8 (double 4 chain) chain)))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 8 (double 4 chain) chain)))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 chain)))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (double 4 (double 4 chain)))))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (double 9 (join 4 (double 2 chain) chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 3 (double 3 (double 3 chain))))))))))))))
    (node (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (double 5 chain)))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (double 1 chain))))))))))))
    (node (node (node
    (leaf (double 17 (join 15 (double 5 (double 5 chain)) (join 2 chain (double 1 chain)))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (join 2 (double 1 chain) chain))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 5 (double 5 chain))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (double 2 (double 2 chain))))))))))))))
    (node (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 (double 4 chain))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (double 4 (double 4 chain)))))))))))))
    (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (double 5 (double 5 (double 5 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 5 (join 10 (double 5 chain) chain)))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (double 4 (double 4 chain)))))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (double 1 (double 4 chain)))))))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 3 (double 3 (double 3 chain)))))))))))))))))
    (node (node (node (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 10 (double 5 chain) (double 1 (double 1 chain)))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))))
    (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (double 2 (join 2 chain (join 10 (double 5 chain) (double 2 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))))
    (node (node (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 7 (double 7 (double 7 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))))
    (node (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 7 (join 16 (double 2 (double 7 chain)) (join 6 (double 3 chain) chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 7 (join 16 (double 2 (double 7 chain)) (double 3 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 6 (double 6 (double 6 chain))))))))))))
    (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 7 (double 7 (double 7 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 4 chain)))))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 10 (double 5 chain) (join 2 (double 1 chain) chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 6 (double 6 (double 6 chain))))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 10 (double 5 chain) (join 2 (double 1 chain) chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (double 7 chain)))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 10 (double 5 chain) (double 1 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (double 1 chain)))))))))))))))))))
    (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (double 5 (double 5 chain)))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 5 chain))))))))))
    (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 (double 3 chain))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 15 (double 5 chain) chain))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 10 (double 5 chain) chain)))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 15 (double 5 chain) (double 1 chain))))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (double 5 chain)))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 5 (join 4 chain (join 1 chain (double 2 chain))))))))))))))
    (node (node (node (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (double 1 (double 1 chain)))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 3 chain)))))))))))))
    (node (node (node (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (double 1 (double 1 chain)))))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 6 (double 3 chain) chain)))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (double 4 (join 3 chain (double 1 chain))))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))))))))))
    (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (double 5 (double 5 (double 5 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (double 7 (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 10 (double 5 chain) chain)))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (join 2 (double 1 chain) chain))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (join 2 (double 1 chain) chain))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (double 7 (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 10 (double 5 chain) chain))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (double 1 chain))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 5 chain))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) chain)))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 3 (double 3 (double 3 chain))))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 chain)))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 3 (double 3 chain)))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 5 (join 4 chain (join 1 chain (double 2 chain))))))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (double 2 (double 2 chain))))))))))))))))
    (node (node (node (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 6 (double 3 chain) (double 1 (double 1 chain)))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 6 (double 3 chain) (double 1 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 4 (join 3 chain (double 4 (double 4 chain)))))))))))
    (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 3 chain)))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 6 (double 3 chain) chain)))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 4 (join 3 chain (double 4 (double 4 chain))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 3 chain))))))))))))
    (node (node (node (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 18 (double 7 (join 2 chain (join 1 chain (double 4 chain)))) (double 1 (double 1 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 1 chain)))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 18 (double 7 (join 2 chain (join 1 chain (double 4 chain)))) (double 1 chain)))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 4 (join 3 chain (join 8 (double 4 chain) chain))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 18 (double 7 (join 2 chain (join 1 chain (double 4 chain)))) chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 4 (join 3 chain (double 4 (double 4 chain)))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 7 (join 2 chain (join 1 chain (double 4 chain)))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (double 2 (double 2 chain))))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))))))))))
    (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (double 4 (double 4 chain)))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 1 chain)))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (double 1 chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 1 (double 1 chain))))))))))))))))
    (node
    (leaf (double 5 (double 5 (double 5 chain))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))
    (node (node (node (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 1 chain (join 3 chain (double 1 (double 1 chain)))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 chain (join 1 chain (join 3 chain (double 1 chain))))))) (join 1 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain))))))))
    (node (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (double 3 (join 6 (double 3 chain) chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (double 3 (double 3 chain))))) (join 1 chain (double 6 (double 6 (double 6 chain))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) chain)) (join 1 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))
    (node (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (double 3 (double 3 chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 3 (double 3 chain))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) chain)) (join 1 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain))))))))
    (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (double 3 (double 3 chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 3 (join 6 (double 3 chain) chain))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) chain)) (join 1 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) chain)) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (double 7 (join 2 chain (join 3 chain (double 1 chain))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) chain)) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (double 2 (double 2 chain))))))))))
    (node (node (node
    (leaf (double 5 (double 5 (double 5 chain))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))
    (node (node (node (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 3 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 3 chain)))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 3 chain (join 1 chain (join 2 chain (double 1 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 4 (double 4 chain)))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (double 3 chain)))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 3 (join 1 chain (double 3 chain))))))))))))
    (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (double 4 (double 4 chain)))) (join 1 chain (join 2 chain (join 1 chain (double 5 (double 5 chain))))))
    (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (double 3 (double 3 chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 3 (join 1 chain (double 3 chain)))))))))))
    (node (node (node (node
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (double 1 (double 1 chain))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 10 (double 3 (join 1 chain (double 3 chain))) chain)))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (double 1 chain)))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 4 (double 4 (join 3 chain (double 4 chain)))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) chain)) (join 1 chain (join 2 chain (join 1 chain (double 5 (double 5 (join 3 chain (double 5 chain)))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) chain)) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 3 (join 1 chain (double 3 (double 3 chain)))))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) chain)) (join 1 chain (join 2 chain (join 1 chain (join 18 (double 5 (double 5 chain)) (double 1 (double 1 chain)))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) chain)) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 4 (double 4 chain))))))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) chain)) (join 1 chain (join 2 chain (join 1 chain (double 5 (double 5 chain)))))))
    (leaf (join 2 chain (join 9 (double 3 (double 3 chain)) chain)) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 4 (join 3 chain (double 1 chain))))))))))))
    (leaf (join 2 chain (double 3 (double 3 chain))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 3 chain (double 1 (double 1 chain)))))))))))))

/-- **Chunk 389 passes the certificate test** at its node (word length 12, masks 3429 and
666); kernel-evaluated. -/
theorem chunk389_ok : ok 12 3429 666 chunk389 = true := by decide +kernel

/-- The depth of chunk 389: the longest branch below the root of the chunk has 28 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk389_depth : depth chunk389 = 28 := by decide +kernel

end Erdos1183.CertChunks
