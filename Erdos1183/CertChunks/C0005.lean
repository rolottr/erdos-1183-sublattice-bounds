module

public import Erdos1183.CertCore

/-!
# Certificate chunk 5 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0010001101` of word length 10: the colour-`false` ranks are the mask `315` and the
colour-`true` ranks the mask `708`.  It has 464 leaves, 463 nodes and depth 39.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 5: the subtree below the word `0010001101`. -/
public def chunk5 : Cert :=
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 1 (double 1 chain))))))) chain)
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 2 (double 2 chain)))))) chain)
    (node (node (leaf (double 4 (double 4 (double 4 chain))) chain)
    (leaf (join 1 chain (double 7 (join 2 chain (join 2 (double 1 chain) chain)))) (join 2 chain (double 7 chain))))
    (node
    (leaf (double 4 (double 4 (double 4 chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 4 chain (double 1 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 1 chain)))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 4 chain (double 1 (double 1 chain))))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 8 (double 3 chain) (double 1 (double 1 chain)))))) chain)
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 (double 3 chain)))))) chain)
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 8 (double 3 chain) (double 1 chain))))) (join 2 chain (double 5 (double 5 chain))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))) (join 2 chain (join 4 chain (double 3 (double 3 chain))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))) chain)
    (leaf (double 5 (join 10 (double 5 chain) chain)) (join 2 chain (join 4 chain (join 1 chain (double 5 chain))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (double 2 chain)))))))
    (node
    (leaf (double 3 (double 5 (double 5 chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 4 (double 2 chain) chain)))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 2 chain))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (double 2 (double 2 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))) (join 2 chain (join 4 chain (double 3 (double 3 chain)))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))) chain)
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 1 (double 1 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (double 1 chain)))))))
    (node (node (node
    (leaf (double 5 (double 5 (join 10 (double 5 chain) chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (double 1 (join 1 chain (double 6 (double 6 chain)))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))
    (node
    (leaf (double 5 (join 15 (double 5 (double 5 chain)) (double 2 chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))
    (node
    (leaf (double 5 (double 5 (double 5 (double 5 chain)))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))
    (leaf (double 5 (join 15 (double 5 (double 5 chain)) chain)) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (double 1 chain))))))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))
    (node
    (leaf (double 5 (double 5 (double 5 (double 5 chain)))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 (join 1 chain (double 3 chain))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain)))))))))
    (leaf (join 20 (double 5 (double 5 (double 5 chain))) chain) (join 2 chain (double 12 (join 4 chain (join 6 (double 3 chain) (double 1 chain)))))))))
    (node
    (leaf (double 5 (join 15 (double 5 (double 5 chain)) chain)) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 1 chain))))))))))
    (leaf (double 5 (double 5 (double 5 chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 1 (double 1 chain)))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 2 (double 2 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (double 1 (join 1 chain (double 6 (double 6 chain)))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))
    (node (node (node
    (leaf (join 1 chain (double 2 (double 7 (join 14 (double 7 chain) chain)))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain)))))))))
    (node
    (leaf (join 1 chain (double 7 (double 7 (double 7 chain)))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 (join 6 (double 3 chain) chain)))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 3 (join 2 chain (double 3 chain)))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 (double 3 chain)))))))))) (join 2 chain (double 7 (join 4 chain (double 1 (double 7 chain)))))))))
    (node
    (leaf (join 1 chain (double 2 (double 7 (join 14 (double 7 chain) chain)))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (double 2 chain)))))))))))
    (node (node (node
    (leaf (join 1 chain (double 7 (double 7 (double 7 chain)))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 6 (double 6 chain))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 3 (join 2 chain (double 3 chain))))))))))))
    (node
    (leaf (join 1 chain (double 7 (double 7 (double 7 chain)))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))))
    (node
    (leaf (join 1 chain (join 23 (double 2 (double 7 (double 7 chain))) (double 3 chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (double 5 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 2 (double 5 chain)))))))))))))
    (leaf (join 1 chain (double 2 (double 7 (double 7 chain)))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 (double 3 chain)))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain)))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 11 (join 1 chain (join 6 (double 3 chain) (join 4 chain (double 1 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 chain))))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 18 (double 6 (double 6 chain)) (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 18 (double 6 (double 6 chain)) (join 4 chain (join 1 chain (double 2 (double 2 chain)))))))) (join 2 chain (double 7 (join 4 chain (double 7 chain)))))
    (leaf (join 1 chain (join 2 chain (double 12 (join 2 (double 1 chain) (join 10 (double 5 chain) (double 2 chain)))))) (join 2 chain (join 4 chain (join 1 chain (double 5 (join 2 chain (join 4 chain (double 5 (double 5 chain)))))))))))
    (node (node
    (leaf (double 11 (double 11 (join 4 chain (join 1 chain (double 3 chain))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 18 (double 6 (double 6 chain)) (join 4 chain (double 3 chain)))))) (join 2 chain (join 4 chain (join 1 chain (double 5 (join 2 chain (join 4 chain (double 5 (double 5 chain))))))))))
    (node
    (leaf (double 11 (double 11 (join 4 chain (join 1 chain (double 3 chain))))) (join 2 chain (double 7 (join 4 chain (join 1 chain (join 6 chain (join 1 chain (join 4 chain (join 6 (double 3 chain) chain)))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 18 (double 6 (double 6 chain)) (double 4 (double 4 chain)))))) (join 2 chain (join 4 chain (join 1 chain (double 5 (join 2 chain (join 4 chain (double 5 (double 5 chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 18 (double 6 (double 6 chain)) chain)))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 6 (double 3 chain) (double 1 (double 1 chain)))))))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (double 12 (join 2 (double 1 chain) (join 10 (double 5 chain) (double 2 chain)))))) (join 2 chain (join 4 chain (join 1 chain (double 5 (join 2 chain (join 4 chain (double 5 chain))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 15 (double 5 (double 5 chain)) (double 1 (double 1 chain))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 23 (double 5 (join 2 chain (join 4 chain (double 5 chain)))) chain)))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 15 (double 5 (double 5 chain)) (double 1 chain)))))))))) (join 2 chain (join 4 chain (join 1 chain (double 5 (join 2 chain (join 4 chain (double 5 chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 15 (double 5 (double 5 chain)) chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain)))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (double 5 (double 5 chain)))))))))) (join 2 chain (join 4 chain (join 1 chain (double 5 (join 2 chain (join 4 chain (double 5 chain)))))))))
    (node
    (leaf (join 1 chain (double 7 (double 7 chain))) (join 2 chain (double 7 (join 4 chain (join 1 chain (join 6 chain (join 1 chain (join 4 chain (join 3 chain (join 2 chain (double 1 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 18 (double 6 (double 6 chain)) chain)))) (join 2 chain (join 4 chain (join 1 chain (join 23 (double 5 (join 2 chain (join 4 chain (double 5 chain)))) (double 1 (double 1 chain)))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 26 (double 11 (join 1 chain (join 6 (double 3 chain) chain))) (double 1 (double 1 chain)))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 26 (double 11 (join 1 chain (join 6 (double 3 chain) chain))) (double 1 chain))))) (join 2 chain (join 4 chain (join 1 chain (double 5 (join 2 chain (join 4 chain (double 5 (double 5 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 18 (double 6 (double 6 chain)) (double 4 chain))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 4 (double 4 chain))))))))))))
    (node (node
    (leaf (double 11 (double 11 (join 4 chain (join 1 chain (double 3 chain))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 26 (double 11 (join 1 chain (join 6 (double 3 chain) chain))) chain)))) (join 2 chain (join 4 chain (join 1 chain (double 5 (join 2 chain (join 4 chain (double 5 (double 5 chain))))))))))
    (node
    (leaf (double 11 (double 11 (join 4 chain (join 1 chain (double 3 chain))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 4 (double 4 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 11 (join 1 chain (join 6 (double 3 chain) chain)))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 (double 4 (double 4 chain)))))))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 18 (double 6 (double 6 chain)) (join 4 chain (join 1 chain (join 4 chain (double 1 (double 1 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 5 (join 2 chain (join 3 chain (double 1 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 18 (double 6 (double 6 chain)) (join 4 chain (join 1 chain (join 4 chain (double 1 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 5 (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 18 (double 6 (double 6 chain)) (double 5 chain))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 5 (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 18 (double 6 (double 6 chain)) (join 4 chain (join 1 chain (join 4 chain (join 2 chain (double 1 (double 1 chain)))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 4 (double 4 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 18 (double 6 (double 6 chain)) (join 4 chain (join 1 chain (join 4 chain (join 2 chain (double 1 chain))))))))) (join 2 chain (join 4 chain (double 6 (double 6 (double 6 (double 6 chain))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 18 (double 6 (double 6 chain)) (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 12 (double 4 (double 4 chain)) chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 18 (double 6 (double 6 chain)) (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 chain))))))))))) (join 2 chain (double 7 (join 4 chain (double 7 (join 1 chain (double 7 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 18 (double 6 (double 6 chain)) (join 4 chain (join 1 chain (join 4 chain (double 3 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 3 (join 2 chain (join 1 chain (join 8 (double 4 chain) (double 3 chain))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 18 (double 6 (double 6 chain)) chain)))) (join 2 chain (join 4 chain (join 1 chain (double 5 (join 2 chain (join 4 chain (double 7 (join 10 (double 5 chain) chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 18 (double 6 (double 6 chain)) chain)))) (join 2 chain (join 4 chain (double 6 (double 6 (double 6 (double 6 chain)))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 18 (double 6 (double 6 chain)) (join 4 chain (join 1 chain (join 4 chain (double 2 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 2 (double 2 chain)))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 18 (double 6 (double 6 chain)) chain)))) (join 2 chain (join 4 chain (join 1 chain (double 5 (join 2 chain (join 4 chain (double 5 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 18 (double 6 (double 6 chain)) chain)))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 (double 4 (double 4 chain))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 18 (double 6 (double 6 chain)) chain)))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 1 (double 1 chain)))))))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 6 (double 6 chain))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 chain))))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 11 (join 1 chain (join 6 (double 3 chain) (double 4 chain))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 18 (double 6 (double 6 chain)) chain)))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 (double 3 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 18 (double 6 (double 6 chain)) chain)))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 (double 2 chain))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 6 (double 6 chain))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) (double 1 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 chain))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 6 (double 6 (join 1 chain (double 6 chain))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) (join 1 chain (double 2 chain))))))))) (join 2 chain (double 7 (join 4 chain (join 1 chain (join 6 chain (join 1 chain (join 4 chain (double 2 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) chain))))))) (join 2 chain (double 7 (join 4 chain (double 1 (double 7 chain))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 6 (double 6 (join 1 chain (double 6 chain))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 1 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) chain))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 4 (double 4 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) chain))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 1 (double 1 chain)))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 2 (double 2 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))
    (node
    (leaf (double 5 (double 5 (double 5 chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 1 chain)))))))) (join 2 chain (join 4 chain (double 1 (double 6 chain))))))))
    (node (node (node (node
    (leaf (double 5 (double 5 (join 10 (double 5 chain) chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))
    (leaf (double 5 (double 5 (double 5 chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 4 (double 4 chain))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 1 (join 6 (double 3 chain) chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 3 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 1 (double 3 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 3 chain)))))))) (join 2 chain (double 5 (double 5 (double 5 chain))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 7 (double 3 chain) (double 1 (double 1 chain)))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 6 (double 3 chain) chain))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 7 (double 3 chain) (double 1 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 4 (double 4 (double 4 chain)))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 3 (join 1 chain (double 3 chain)))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 6 (double 3 chain) chain))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 7 (double 3 chain) chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 4 (double 4 (double 4 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 3 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))) (join 2 chain (double 5 (double 5 (double 5 chain))))))))
    (node (leaf (double 5 (double 5 (double 5 chain))) (join 2 chain (double 5 (double 5 chain))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 17 (double 6 (join 1 chain (double 5 chain))) (double 1 (double 1 chain)))))) (join 2 chain (join 17 (double 5 (double 5 chain)) chain)))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 17 (double 6 (join 1 chain (double 5 chain))) (double 1 chain))))) (join 2 chain (double 5 (double 5 chain)))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 6 (join 1 chain (join 10 (double 5 chain) chain)))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 6 (join 1 chain (double 5 chain)))))) (join 2 chain (double 5 (double 5 chain)))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))) (join 2 chain (join 17 (double 5 (double 5 chain)) (double 1 chain)))))))
    (node (node
    (leaf (double 5 (double 5 (double 5 chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 17 (double 6 (join 1 chain (double 5 chain))) (double 1 (double 1 chain)))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (double 2 (double 2 (double 2 chain)))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 4 (join 8 (double 4 chain) chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 (join 6 (double 3 chain) chain)))))))))) (join 2 chain (join 4 chain (double 6 (double 6 (double 6 chain)))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 4 (join 8 (double 4 chain) chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 3 chain (double 1 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) chain)))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 3 chain (double 1 (double 1 chain))))))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (double 2 (double 2 (double 2 chain)))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (double 1 (double 1 chain))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (double 1 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (double 1 chain)))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (double 4 (double 4 chain)))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 4 (join 8 (double 4 chain) (join 2 chain (join 8 (double 4 chain) chain)))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 4 (join 8 (double 4 chain) (join 2 chain (double 4 chain)))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))))))))))))))
    (node (node (node
    (leaf (join 1 chain (double 7 (double 7 (double 7 (double 7 chain))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (double 5 (join 4 chain (join 1 chain (double 2 chain)))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))))
    (leaf (join 1 chain (join 31 (double 7 (join 22 (double 7 (join 14 (double 7 chain) chain)) chain)) (double 3 chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 chain)))))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (double 5 (join 4 chain (join 1 chain (double 2 chain)))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (double 5 chain))))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 15 (double 5 chain) (double 1 chain)))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 10 (double 5 chain) chain))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 15 (double 5 chain) chain))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 (double 3 chain))))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (double 5 chain))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (double 5 (double 5 chain)))))))))))))))
    (node (node
    (leaf (join 1 chain (double 7 (join 22 (double 7 (join 14 (double 7 chain) chain)) chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 10 (double 5 chain) (double 1 chain)))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (double 2 (join 2 chain (join 10 (double 5 chain) (double 2 chain))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 10 (double 5 chain) (double 1 (double 1 chain))))))))))))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (double 3 (double 3 (double 3 chain)))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) (double 1 (double 4 chain))))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (double 4 (double 4 chain)))))))))))))) (join 2 chain (join 4 chain (double 8 (join 6 (double 3 chain) (double 8 (double 8 chain))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 9 (double 3 (double 3 chain)) (double 2 (double 2 chain)))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (double 5 (double 5 chain)))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (double 1 chain))))))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 9 (double 3 (double 3 chain)) (join 2 (double 1 chain) chain))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 9 (double 3 (double 3 chain)) (double 1 chain))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (double 5 chain))))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (double 3 (double 3 (double 3 chain)))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (double 4 (double 4 chain)))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 chain))))))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 8 (double 4 chain) chain))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 8 (double 4 chain) chain)))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (double 5 (double 5 (double 5 chain))))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 8 (double 4 chain) (double 2 chain)))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 8 (double 4 chain) chain)))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (double 5 (double 5 (double 5 chain)))))))))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 3 chain))))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 9 (double 3 (double 3 chain)) (join 1 chain (double 3 chain)))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (double 5 (double 5 (double 5 chain))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) (double 4 chain)))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 (double 4 chain))))))))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (double 4 (double 5 chain)))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 3 chain (double 1 chain)))))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 9 (double 3 (double 3 chain)) chain)))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 3 chain (double 1 (double 1 chain))))))))))))))))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (double 3 (double 3 (double 3 chain)))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 9 (double 3 (double 3 chain)) (double 2 chain))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 2 chain))))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 9 (double 3 (double 3 chain)) chain)))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 (double 3 chain)))))))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (double 3 (double 3 (double 3 chain)))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 chain))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (double 3 (double 3 chain))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 1 chain (double 13 (join 1 chain (join 12 (double 6 chain) (double 1 chain))))))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (double 5 (double 5 chain)))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (double 1 chain)))))))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (double 2 (double 2 (join 2 chain (double 9 chain))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 19 (double 5 (double 5 chain)) (double 1 (double 1 chain))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 19 (double 5 (double 5 chain)) (double 1 chain)))))))))))) (join 2 chain (double 7 (join 4 chain (join 1 chain (join 6 chain (join 20 (double 7 chain) chain))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (double 3 chain)))))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 3 (double 3 chain))))))))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (double 5 (join 14 (double 5 chain) chain)))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (double 5 (join 12 (double 5 chain) chain))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 6 (join 1 chain (join 10 (double 5 chain) (join 1 chain (join 3 chain (join 4 chain (double 6 (double 6 chain))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 3 (double 3 chain)))))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (double 5 (double 5 chain)))))))))))) (join 2 chain (double 7 (join 4 chain (join 1 chain (join 6 chain (double 7 (join 4 chain (double 7 chain))))))))))))
    (leaf (join 1 chain (double 7 (join 22 (double 7 (join 14 (double 7 chain) chain)) chain))) (join 2 chain (double 7 (join 4 chain (join 1 chain (join 6 chain (join 20 (double 7 chain) chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (double 2 (join 2 chain (join 10 (double 5 chain) (double 2 chain))))))))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 3 chain (double 1 (double 1 chain)))))))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (double 4 (join 4 chain (join 3 chain (double 1 chain)))))))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (double 5 (join 10 (double 5 chain) chain))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 3 chain (join 2 (double 1 chain) chain))))))))))))))))) (join 2 chain (double 7 (join 4 chain (join 1 chain (join 6 chain (join 25 (double 7 chain) chain))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 3 chain (join 2 (double 1 chain) chain))))))))))))))))) (join 2 chain (double 7 (join 4 chain (join 1 chain (join 6 chain (double 7 (join 4 chain (double 7 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 3 chain (double 1 chain))))))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (double 5 (join 10 (double 5 chain) chain))))))))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 29 (double 3 (double 3 (join 3 chain (double 10 chain)))) (double 1 (double 1 chain))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 3 chain))))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 29 (double 3 (double 3 (join 3 chain (double 10 chain)))) (double 1 chain)))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 (double 4 chain))))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 (join 26 (double 3 (join 3 chain (double 10 chain))) chain)))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 3 (join 1 chain (double 3 chain)))))))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 (double 3 (join 3 chain (double 10 chain)))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (double 5 (double 5 chain)))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 (double 4 chain)))))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (double 2 (join 2 chain (double 5 (double 5 chain))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 (join 3 chain (double 1 chain)))))))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (double 1 (double 1 chain))))))))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (double 2 chain))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 2 chain))))))))))))))))
    (node (node
    (leaf (join 1 chain (double 7 (double 7 (double 7 (double 7 chain))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (double 3 (double 3 chain))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain))))))))))))))
    (leaf (join 1 chain (join 31 (double 7 (join 22 (double 7 (join 14 (double 7 chain) chain)) chain)) chain)) (join 2 chain (double 7 (join 4 chain (double 7 (double 7 chain)))))))
    (leaf (join 1 chain (join 31 (double 7 (join 22 (double 7 (join 14 (double 7 chain) chain)) chain)) chain)) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain))))))))))))))))
    (leaf (join 1 chain (double 7 (join 22 (double 7 (join 14 (double 7 chain) chain)) chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (double 7 (join 4 chain (join 2 chain (double 1 chain)))))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 4 (join 8 (double 4 chain) (join 2 chain (double 4 chain)))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (double 5 chain))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 1 chain)))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) chain)))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (double 4 (double 4 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) chain)))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 1 (double 1 chain))))))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) chain)))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (double 2 (double 2 chain))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (double 2 (double 2 chain))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (double 1 (double 1 chain))))))))))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 24 (double 6 (double 6 (double 6 chain))) (double 1 (double 1 chain)))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 15 (double 4 (join 8 (double 4 chain) chain)) (double 2 (double 2 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (double 7 chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 7 (join 1 chain (join 3 chain (join 2 chain (double 1 chain)))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (double 7 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 6 (join 18 (double 6 (double 6 chain)) chain))))) (join 2 chain (join 4 chain (double 6 (double 6 (double 6 chain)))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 5 (join 1 chain (double 5 (double 5 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 2 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 7 (join 1 chain (join 3 chain (double 2 chain))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 2 (double 2 chain)))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 5 (join 1 chain (double 5 (double 5 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 6 (join 18 (double 6 (double 6 chain)) chain))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 2 (double 2 chain))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 6 (double 6 (double 6 chain)))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (double 1 (double 1 chain)))))))))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 5 (join 1 chain (double 5 (double 5 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 17 (double 6 (join 1 chain (double 5 chain))) (join 2 (double 1 chain) (double 3 (double 3 chain))))))) (join 2 chain (double 11 (join 4 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 chain)))))))))
    (node
    (leaf (join 1 chain (double 7 (double 7 (join 14 (double 7 chain) chain)))) (join 2 chain (join 29 (double 11 (join 4 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 chain))))))) chain)))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 7 (join 1 chain (join 6 (double 3 chain) chain)))))))))) (join 2 chain (join 29 (double 11 (join 4 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 chain))))))) (double 1 chain)))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 5 (join 1 chain (double 5 (double 5 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (double 3 chain))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 17 (double 6 (join 1 chain (double 5 chain))) (join 2 (double 1 chain) (double 3 (double 3 chain))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (double 1 (double 3 chain)))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 7 (join 1 chain (join 6 (double 3 chain) chain)))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (double 1 (join 6 (double 3 chain) chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 17 (double 6 (join 1 chain (double 5 chain))) (join 2 (double 1 chain) (double 3 chain)))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (double 1 (join 6 (double 3 chain) (double 1 chain))))))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 4 (join 8 (double 4 chain) chain)))))))) (join 2 chain (double 11 (join 4 chain (join 1 chain (join 2 chain (double 4 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 4 (join 8 (double 4 chain) chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (double 1 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 17 (double 6 (join 1 chain (double 5 chain))) (double 1 chain))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (double 1 (double 1 chain)))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 6 (join 1 chain (join 10 (double 5 chain) chain)))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 6 (join 1 chain (double 5 chain)))))) (join 2 chain (double 5 (double 5 (double 5 chain))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (double 1 (double 1 chain))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 3 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (double 1 chain)))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 4 (double 4 (double 4 chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 1 chain (double 4 (join 1 chain (double 3 chain)))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 (double 3 chain)))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 3 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 4 (double 4 (double 4 chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 3 (double 3 chain)))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 chain)))))))) (join 2 chain (double 5 (double 5 (double 5 chain)))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))) (join 2 chain (double 5 (double 5 (join 10 (double 5 chain) chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))) (join 2 chain (join 4 chain (join 1 chain (double 5 (join 2 chain (join 3 chain (double 1 chain)))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 2 chain (double 1 (double 1 chain)))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 2 (double 2 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))
    (node (leaf (join 1 chain (double 7 (double 7 chain))) (join 2 chain (double 7 chain))) (node
    (node (node
    (leaf (join 1 chain (double 7 (double 7 chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 1 chain))))))))))
    (node
    (leaf (join 1 chain (double 7 (join 16 (double 7 chain) chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) chain))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 5 (join 4 chain (double 1 chain))))))))))))))
    (node (node
    (leaf (join 1 chain (double 7 (join 17 (double 7 chain) chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) chain))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 2 (double 2 chain))))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 6 (join 1 chain (double 6 (double 6 chain))))))) (join 2 chain (join 19 (double 7 chain) (double 3 chain))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) (join 3 chain (double 2 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (double 2 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) chain))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 5 (join 4 chain (join 4 (double 2 chain) chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) chain))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 4 (join 3 chain (double 4 (double 4 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 4 (join 3 chain (join 8 (double 4 chain) (double 1 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 2 chain (double 1 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 1 (double 1 chain)))))))))))))))
    (node
    (leaf (double 5 (double 5 (double 5 chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))
    (node (node (leaf (join 1 chain (double 7 (double 7 chain))) (join 2 chain (double 7 chain)))
    (node (node (node
    (leaf (join 1 chain (double 7 (double 7 chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 1 chain (double 3 (double 3 chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 3 (double 3 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 1 chain (double 3 (double 3 (double 3 chain)))))))))))
    (node
    (leaf (join 1 chain (join 17 (double 7 chain) (join 3 chain (double 2 chain)))) (join 2 chain (join 18 (double 7 chain) (double 2 chain))))
    (leaf (join 1 chain (join 17 (double 7 chain) chain)) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 3 (double 3 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 1 chain (double 3 (join 6 (double 3 chain) chain)))))))))
    (node
    (leaf (join 1 chain (double 7 (double 7 chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (double 1 chain)))))))))
    (leaf (join 1 chain (join 17 (double 7 chain) chain)) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))))))))
    (leaf (join 1 chain (double 7 chain)) (join 2 chain (double 7 (join 4 chain (join 1 chain (join 2 chain (join 3 chain (double 1 chain)))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 2 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (double 2 (double 2 chain))))))))
    (node
    (leaf (double 5 (double 5 (double 5 chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 6 (double 2 (double 2 chain)) chain)))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (double 2 (double 2 (double 2 chain))))))))))))
    (node (node (node
    (leaf (double 5 (double 5 (double 5 chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 3 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 1 chain (double 3 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 3 chain (join 1 chain (join 2 chain (double 1 chain))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 4 (double 4 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 3 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 1 chain (double 3 (join 1 chain (double 3 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))) (join 2 chain (double 5 (double 5 (double 5 chain))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 4 (double 4 chain)))))))))
    (node (leaf (double 5 (double 5 (double 5 chain))) (join 2 chain (double 5 (double 5 chain))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 3 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (double 1 (join 1 chain (double 3 chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (double 1 (join 1 chain (join 6 (double 3 chain) chain))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 4 chain))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 4 (join 3 chain (double 1 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 1 (double 1 chain))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (double 1 (double 1 chain))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 2 chain))))) (join 2 chain (join 4 chain (join 1 chain (double 2 chain)))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (double 1 (double 1 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))
    (node (node
    (leaf (double 3 (double 5 (double 5 chain))) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))
    (node
    (leaf (join 1 chain (double 2 (join 2 chain (join 10 (double 5 chain) (double 2 chain))))) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))
    (node
    (leaf (double 5 (double 5 chain)) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 1 (double 1 chain))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (double 1 chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 1 chain)))))))))) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (double 4 (double 4 chain)))))))))
    (node (node (node
    (leaf (join 1 chain (join 23 (double 2 (double 7 (double 7 chain))) (double 1 chain))) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))
    (leaf (join 1 chain (join 23 (double 2 (double 7 (double 7 chain))) chain)) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))))))))))
    (node
    (leaf (join 1 chain (double 2 (join 21 (double 7 (double 7 chain)) chain))) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))
    (leaf (join 1 chain (double 2 (double 7 (double 7 chain)))) (join 2 chain (double 7 (double 7 chain))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 (join 3 chain (join 8 (double 4 chain) chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 (join 3 chain (double 4 (double 4 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 15 (double 4 (join 3 chain (double 4 chain))) chain)))))) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 15 (double 4 (join 3 chain (double 4 chain))) chain)))))) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (double 4 (double 4 (double 4 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 (join 3 chain (double 4 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (double 4 (double 4 chain))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 4 chain (double 1 (double 1 chain))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 1 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 4 chain (double 1 chain)))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (double 5 (join 2 (double 1 chain) chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 5 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (double 4 (double 4 (double 4 chain))))))))))
    (node (node
    (leaf (join 1 chain (double 7 (double 7 chain))) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (double 4 (double 4 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 2 (double 2 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (double 4 (double 4 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 1 (double 1 chain))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (double 2 (double 2 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (double 1 (double 1 chain))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (double 1 chain))))))) (join 2 chain (double 5 (double 5 chain))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 chain)))))) (join 2 chain (join 4 chain (double 3 (double 3 chain)))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 (double 3 chain))))))) (join 2 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 2 chain)))))))) (join 2 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (double 2 chain))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))) (join 2 chain (join 4 chain (double 3 (double 3 (double 3 chain))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 3 chain (double 1 (double 1 chain)))))))))) (join 2 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 3 chain (double 1 chain))))))))) (join 2 chain (double 4 (double 5 chain)))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 (double 4 chain))))))) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (double 4 chain))))))
    (node
    (leaf (double 5 (double 5 (join 3 chain (double 5 chain)))) (join 2 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (join 1 chain (double 3 chain))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 3 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))))
    (node (node
    (leaf (double 5 (double 5 (join 3 chain (double 5 chain)))) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 8 (double 4 chain) chain))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 8 (double 4 chain) (double 2 chain))))))) (join 2 chain (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))
    (node
    (leaf (double 5 (double 5 (join 3 chain (double 5 chain)))) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 8 (double 4 chain) chain))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 8 (double 4 chain) chain)))))) (join 2 chain (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 chain)))))) (join 2 chain (join 4 chain (join 1 chain (double 4 (double 4 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))) (join 2 chain (join 4 chain (double 3 (double 3 (double 3 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))) (join 2 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (double 1 chain))))))))
    (node
    (leaf (double 5 (double 5 chain)) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (double 1 (double 1 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 3 chain))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (double 1 (double 1 chain)))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 6 (double 3 chain) chain))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (double 4 (join 3 chain (double 1 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))
    (node
    (leaf (double 5 (double 5 (join 3 chain (double 5 chain)))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 6 (double 3 chain) chain))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (join 2 (double 1 chain) chain))))))) (join 2 chain (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (double 2 (double 2 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 6 (double 3 chain) chain))))))
    (node
    (leaf (double 5 (double 5 (join 3 chain (double 5 chain)))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 6 (double 3 chain) chain))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (join 2 (double 1 chain) chain))))))) (join 2 chain (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (double 1 chain))))))) (join 2 chain (double 5 chain)))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) chain)))))) (join 2 chain (join 4 chain (double 3 (double 3 (double 3 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 chain)))))) (join 2 chain (join 4 chain (double 3 (double 3 chain))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))) (join 2 chain (double 5 (join 4 chain (join 1 chain (double 2 chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))) (join 2 chain (join 4 chain (join 1 chain (double 2 (double 2 chain)))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 6 (double 3 chain) (double 1 (double 1 chain)))))) chain)
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 6 (double 3 chain) (double 1 chain))))) (join 2 chain (double 4 (double 4 chain)))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))) (join 2 chain (join 4 chain (double 3 chain))))
    (node (node
    (leaf (double 4 (double 4 (double 4 chain))) (join 2 chain (join 4 chain (join 7 (double 3 chain) chain))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 6 (double 3 chain) chain)))) (join 2 chain (join 4 chain (double 3 (join 1 chain (double 3 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 6 (double 3 chain) chain)))) (join 2 chain (join 4 chain (join 7 (double 3 chain) (double 1 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))) (join 2 chain (join 4 chain (double 3 chain)))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (double 1 (double 1 chain))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 1 chain))))))
    (node
    (leaf (double 4 (double 4 (double 4 chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (double 1 chain)))))) (join 2 chain (double 5 (join 8 (double 4 chain) chain))))))
    (node (node
    (leaf (double 4 (double 4 (double 4 chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (double 2 (double 2 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (double 3 (double 3 (double 3 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 5 (join 4 chain (join 1 chain (double 2 chain)))))))) (join 2 chain (double 5 (join 4 chain (double 5 chain)))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (double 3 (double 3 chain))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 chain)))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (double 3 (double 3 (double 3 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) chain)))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 5 chain))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (double 1 chain))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (join 2 (double 1 chain) chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 7 (join 3 chain (join 10 (double 5 chain) chain)))))) (join 2 chain (double 5 (join 4 chain (double 5 (join 3 chain (double 5 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 6 (double 3 chain) chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (double 2 (double 2 chain))))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (join 2 (double 1 chain) chain))))))))))
    (leaf (double 13 (join 12 (double 4 (double 4 chain)) chain)) (join 2 chain (double 5 (join 4 chain (double 5 (join 3 chain (double 5 chain))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (double 4 (join 3 chain (double 1 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 6 (double 3 chain) chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (double 1 (double 1 chain)))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (double 3 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (double 1 (double 1 chain)))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain))))))) (join 2 chain (double 5 (join 4 chain (double 5 chain))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (double 3 (double 3 (double 3 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (double 1 chain))))))) (join 2 chain (double 5 (join 4 chain (double 5 chain))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (double 3 (double 3 (double 3 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (double 4 (double 4 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 chain)))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 8 (double 4 chain) chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 8 (double 4 chain) chain)))))))) (join 2 chain (double 5 (join 4 chain (double 5 (join 3 chain (double 5 chain))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 8 (double 4 chain) (double 2 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 8 (double 4 chain) chain)))))))) (join 2 chain (double 5 (join 4 chain (double 5 (join 3 chain (double 5 chain)))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 3 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (join 1 chain (double 3 chain)))))))) (join 2 chain (double 5 (join 4 chain (double 5 (join 3 chain (double 5 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (double 4 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 (double 4 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain)))))) (join 2 chain (double 5 (join 4 chain (join 13 (double 5 chain) chain))))))))
    (node
    (leaf (join 1 chain (join 2 chain (double 5 (double 5 (double 5 chain))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (double 3 (double 3 (double 3 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 chain)))))))))
    (node (node
    (leaf (double 13 (join 12 (double 4 (double 4 chain)) chain)) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 1 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (double 4 (double 4 chain)))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 2 (double 2 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (double 3 (double 3 chain))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain))))))) (join 2 chain (double 5 (join 4 chain (double 5 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (double 2 chain))))))) (join 2 chain (double 4 (double 4 (double 4 chain))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (double 1 (double 1 chain)))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (double 5 (join 15 (double 5 (double 5 chain)) chain)))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (node
    (leaf (join 1 chain (join 2 chain (double 5 (double 5 (join 10 (double 5 chain) chain))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (double 5 (double 5 (double 5 (double 5 chain)))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (double 4 (double 4 chain))))))))) (join 2 chain (double 7 (double 7 chain)))))
    (node
    (leaf (join 1 chain (join 2 chain (double 5 (double 5 (double 5 (double 5 chain)))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (node
    (leaf (join 1 chain (double 7 (double 7 (double 7 chain)))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 3 chain)))))))))))
    (node
    (leaf (double 4 (join 1 chain (double 7 (join 14 (double 7 chain) chain)))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 3 chain (join 1 chain (join 2 chain (double 1 chain))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 20 (double 5 (double 5 (double 5 chain))) chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 3 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))))))
    (leaf (join 1 chain (join 2 chain (double 5 (double 5 (double 5 chain))))) (join 2 chain (double 5 (join 4 chain (double 5 (double 5 chain)))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (double 2 (double 2 (double 2 chain))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 6 (double 2 (double 2 chain)) chain))))))))) (join 2 chain (double 5 (join 4 chain (double 5 (double 5 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (double 2 (double 2 chain)))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 2 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))) (join 2 chain (double 7 (double 7 chain))))))
    (node
    (leaf (join 1 chain (join 2 chain (double 5 (double 5 (double 5 chain))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (double 1 (double 6 chain))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 1 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))) (join 2 chain (double 5 (join 4 chain (double 5 (double 5 chain)))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 (double 1 chain))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 2 (double 2 chain)))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 chain)))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 7 (double 7 (double 7 chain)))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) chain))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 4 (double 4 chain))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 1 chain)))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 1 chain (double 6 (double 6 (join 1 chain (double 6 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 7 (double 7 (double 7 chain)))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) chain))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 7 (join 3 chain (join 4 chain (join 1 chain (join 6 chain (join 1 chain (join 4 chain (double 2 chain))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) (join 1 chain (double 2 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 1 chain (double 6 (double 6 (join 1 chain (double 6 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 4 (double 4 chain))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) (double 1 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 chain)))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 12 (double 4 (double 4 chain)) (double 1 (double 1 chain))))))))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 1 chain (double 6 (double 6 chain))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))))))) (join 2 chain (double 7 (join 19 (double 5 (double 7 chain)) chain))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 1 (double 1 chain))))))))))))))))) (join 2 chain (join 30 (double 7 (join 19 (double 5 (double 7 chain)) chain)) chain)))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 (double 4 (double 4 chain)))))))))))))) (join 2 chain (join 30 (double 7 (join 19 (double 5 (double 7 chain)) chain)) chain)))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (double 5 (join 2 chain (join 4 chain (double 5 chain)))))))))) (join 2 chain (join 30 (double 7 (join 19 (double 5 (double 7 chain)) chain)) chain)))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 2 (double 2 chain))))))))))))))))) (join 2 chain (join 30 (double 7 (join 19 (double 5 (double 7 chain)) chain)) (join 1 chain (join 4 chain (double 2 chain)))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (double 6 (double 6 (double 6 (double 6 chain))))))))) (join 2 chain (join 30 (double 7 (join 19 (double 5 (double 7 chain)) chain)) chain)))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 7 (join 3 chain (join 4 chain (join 1 chain (join 6 chain (double 5 (join 10 (double 5 chain) chain)))))))))) (join 2 chain (join 30 (double 7 (join 19 (double 5 (double 7 chain)) chain)) chain)))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 7 (join 3 chain (join 4 chain (join 1 chain (join 6 chain (join 1 chain (join 4 chain (join 3 chain (join 4 (double 2 chain) chain)))))))))))) (join 2 chain (join 30 (double 7 (join 19 (double 5 (double 7 chain)) chain)) (join 1 chain (join 4 chain (double 3 chain))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (double 6 (double 6 (double 6 (double 6 chain))))))))) (join 2 chain (join 30 (double 7 (join 19 (double 5 (double 7 chain)) chain)) (join 1 chain (join 4 chain (join 2 chain (double 1 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 4 (double 4 chain))))))))))))) (join 2 chain (join 30 (double 7 (join 19 (double 5 (double 7 chain)) chain)) (join 1 chain (join 4 chain (join 2 chain (double 1 (double 1 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 5 (join 2 chain (join 3 chain (double 1 chain)))))))))))))) (join 2 chain (double 5 (join 21 (double 7 (double 7 chain)) chain))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 8 (join 1 chain (join 21 (double 7 (double 7 chain)) (join 1 chain (join 2 chain (double 1 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 1 chain (double 11 (join 1 chain (join 6 (double 3 chain) chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 8 (join 1 chain (join 21 (double 7 (double 7 chain)) chain)))))) (join 2 chain (join 4 chain (double 11 (double 11 (join 4 chain (join 1 chain (double 3 chain)))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 8 (join 1 chain (join 21 (double 7 (double 7 chain)) (join 1 chain (double 2 chain)))))))) (join 2 chain (double 5 (join 21 (double 7 (double 7 chain)) (double 5 chain)))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 8 (join 1 chain (join 21 (double 7 (double 7 chain)) chain)))))) (join 2 chain (join 4 chain (double 11 (double 11 (join 4 chain (join 1 chain (double 3 chain))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 4 (double 4 chain))))))))))))) (join 2 chain (double 4 (join 30 (double 4 (join 4 chain (double 11 chain))) chain))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (double 5 (join 2 chain (join 4 chain (double 5 (double 5 chain))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 1 chain (join 26 (double 11 (join 1 chain (join 6 (double 3 chain) chain))) (double 1 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 8 (join 1 chain (join 21 (double 7 (double 7 chain)) chain)))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 1 chain (join 26 (double 11 (join 1 chain (join 6 (double 3 chain) chain))) (double 1 (double 1 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))))) (join 2 chain (double 7 (double 7 (double 7 chain))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 chain)))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 1 chain (double 11 (join 1 chain (join 6 (double 3 chain) (join 4 chain (double 1 chain))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 2 (double 3 chain)))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 (double 3 chain)))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 (double 3 chain)) chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (double 1 chain))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))) (join 2 chain (double 7 (double 7 (double 7 chain))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 1 (join 1 chain (double 6 (double 6 chain)))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 2 chain))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 2 (double 2 chain))))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 3 chain (double 1 (double 1 chain)))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 6 (double 2 (double 2 chain)) chain)))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 4 (join 3 chain (double 1 chain)))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 6 (double 2 (double 2 chain)) chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))))))) (join 2 chain (double 7 (double 7 (double 7 chain))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 3 chain (double 2 (double 2 chain)))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 6 (double 2 (double 2 chain)) chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))))))) (join 2 chain (double 7 (double 7 (double 7 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 3 chain (double 1 chain))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 1 chain (double 6 (double 6 (join 1 chain (double 5 chain))))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 1 chain (double 6 (join 1 chain (join 11 (double 5 chain) chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 1 chain))))))))))))))) (join 2 chain (double 7 (double 7 (double 7 chain))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 3 chain)))))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain)))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 1 chain (double 6 (double 6 (join 1 chain (double 5 chain)))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 7 (double 7 (double 7 chain)))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 1 chain (join 21 (double 6 (join 1 chain (join 11 (double 5 chain) chain))) chain)))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 1 chain (double 6 (double 6 (join 1 chain (double 5 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))) (join 2 chain (double 7 (double 7 (double 7 chain))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 2 (double 2 (double 2 chain))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))) (join 2 chain (double 5 (join 4 chain (double 5 (double 5 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (double 1 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 1 (double 1 chain))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain)))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (double 3 (double 3 chain))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (double 5 (double 5 (double 5 chain))))) (join 2 chain (double 5 (join 4 chain (double 5 chain)))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (double 2 chain))))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 2 (double 2 chain))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (double 5 (double 5 (double 5 chain))))) (join 2 chain (double 5 (join 4 chain (join 10 (double 5 chain) chain)))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 7 (join 3 chain (double 5 chain)))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 2 (double 2 (double 2 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))) (join 2 chain (join 19 (double 5 (join 4 chain (double 5 chain))) (double 1 (double 1 chain)))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (double 3 (double 3 chain))))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (double 5 (double 5 (double 5 chain))))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 8 (double 3 chain) (double 1 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 (double 3 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 8 (double 3 chain) (double 1 (double 1 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))) (join 2 chain (double 4 (double 4 (double 4 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))) (join 2 chain (double 4 (double 4 chain))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))) (join 2 chain (join 4 chain (join 1 chain (double 2 (double 2 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))

/-- **Chunk 5 passes the certificate test** at its node (word length 10, masks 315 and
708); kernel-evaluated. -/
theorem chunk5_ok : ok 10 315 708 chunk5 = true := by decide +kernel

/-- The depth of chunk 5: the longest branch below the root of the chunk has 39 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk5_depth : depth chunk5 = 39 := by decide +kernel

end Erdos1183.CertChunks
