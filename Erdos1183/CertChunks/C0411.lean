module

public import Erdos1183.CertCore

/-!
# Certificate chunk 411 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01011001110100101` of word length 17: the colour-`false` ranks are the mask `46181` and the
colour-`true` ranks the mask `84890`.  It has 96 leaves, 95 nodes and depth 19.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 411: the subtree below the word `01011001110100101`. -/
public def chunk411 : Cert :=
    (node (node (node (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 1 (double 1 chain))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) chain))))))
    (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 (double 2 chain))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) chain))))))
    (node (node (node
    (leaf (double 5 (join 10 (double 5 chain) (join 2 chain (join 1 chain (join 4 chain (double 1 chain)))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) chain))))))
    (node (node (node (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 3 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) chain))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 3 chain (join 1 chain (join 2 chain (double 1 chain))))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 4 (double 4 chain))))))))))))
    (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (double 3 chain)))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 1 chain (double 3 chain))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (double 3 chain)))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 4 (double 4 chain)))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (double 5 (join 2 chain (double 5 chain))))))))))
    (node (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 4 (join 2 chain (double 4 chain))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 4 chain))))))))))
    (node
    (leaf (double 5 (join 10 (double 5 chain) (join 2 chain (double 5 chain)))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 4 chain) chain))))))))))
    (node (node (node (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 1 (double 1 chain)))))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 1 chain (double 3 chain))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 1 chain))))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 4 (double 4 (double 4 chain)))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 3 chain (join 1 chain (join 6 (double 3 chain) chain)))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 4 (join 4 chain (join 1 chain (double 3 chain))))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 3 chain (join 1 chain (double 3 chain)))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 1 chain (double 3 chain)))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 4 (double 4 chain))))))))))))))
    (node
    (leaf (double 5 (join 10 (double 5 chain) (join 2 chain (double 5 chain)))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 1 chain (join 3 chain (double 1 chain)))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 1 chain (join 3 chain (double 1 (double 1 chain))))))))))))))))))
    (node (node
    (leaf (double 6 (double 6 (join 12 (double 6 chain) chain))) (join 1 chain (double 7 (join 6 (double 3 chain) chain))))
    (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 3 chain (double 2 chain))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 1 chain (double 2 chain))))))))))))
    (node (node (node
    (leaf (join 27 (double 5 (join 10 (double 5 chain) chain)) (double 1 chain)) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))))
    (leaf (join 27 (double 5 (join 10 (double 5 chain) chain)) chain) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (double 3 (double 3 chain)))))))))))))
    (leaf (double 5 (join 10 (double 5 chain) chain)) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (double 5 chain))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 1 chain (double 2 (double 2 chain))))))))))))))))
    (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (double 3 chain)))))))) (join 1 chain (join 22 (double 7 (join 6 (double 3 chain) chain)) chain)))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))) (join 1 chain (join 22 (double 7 (join 6 (double 3 chain) chain)) (double 1 chain)))))))
    (node (node (node
    (leaf (double 6 (double 6 (join 12 (double 6 chain) chain))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (double 1 chain)))))))))))
    (node (node (node (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))))
    (node
    (leaf (double 6 (double 6 (double 6 (double 6 chain)))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))))
    (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 4 (join 2 chain (double 4 (double 4 chain)))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))))
    (node
    (leaf (double 5 (join 10 (double 5 chain) (join 2 chain (join 1 chain (join 5 chain (join 1 chain (double 4 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (double 1 chain))))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 2 chain (double 1 chain))))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (double 1 (double 1 chain)))))))))))))))))))
    (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (double 3 chain))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (double 3 chain))))))))))))
    (node
    (leaf (double 6 (double 6 (double 6 (double 6 chain)))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 6 (double 3 chain) chain))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 6 (double 3 chain) (double 1 chain))))))))))))))))
    (node (node
    (leaf (double 5 (join 10 (double 5 chain) (join 2 chain (join 1 chain (double 5 chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (double 2 chain)))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (double 2 chain))))))))))))))
    (node
    (leaf (double 5 (join 10 (double 5 chain) (join 2 chain (double 6 chain)))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))) (join 1 chain (double 7 (join 6 (double 3 chain) (join 2 chain (join 5 chain (join 6 chain (double 1 chain)))))))))))
    (node (node (node
    (leaf (double 5 (join 10 (double 5 chain) (join 2 chain (join 1 chain (double 5 chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))))
    (node
    (leaf (double 6 (double 6 (double 6 (double 6 chain)))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 1 chain (double 4 chain))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (double 4 chain)))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (double 1 (join 1 chain (double 4 chain)))))))))))))))
    (node
    (leaf (double 5 (join 10 (double 5 chain) (join 2 chain (double 6 chain)))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))))
    (node
    (leaf (double 6 (double 6 (double 6 (double 6 chain)))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (double 3 chain))))))))))))
    (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 4 (join 2 chain (double 4 (double 4 chain)))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (double 1 chain)))))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (double 5 (join 2 chain (join 5 chain (join 4 chain (double 1 chain))))))))))))))
    (node (node (node (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 2 chain (double 1 (double 1 chain))))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 2 chain (double 1 chain)))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 4 (double 4 chain))))))))))))
    (node (node (node (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))))
    (node
    (leaf (double 13 (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 chain))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))))
    (node
    (leaf (double 5 (join 10 (double 5 chain) (join 2 chain (join 1 chain (double 5 (double 5 chain)))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))))
    (node (node
    (leaf (double 5 (join 10 (double 5 chain) (join 2 chain (join 1 chain (join 10 (double 5 chain) chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (double 1 chain)))))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (double 11 (join 2 chain (join 5 chain (join 4 chain (join 2 (double 1 chain) chain))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 chain)))))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (double 1 (double 1 chain))))))))))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (double 3 chain))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (double 3 chain))))))))))))))
    (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 2 chain (join 1 chain (double 2 chain))))))))))) (join 1 chain (double 13 (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))
    (node (node
    (leaf (double 13 (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 8 (double 3 chain) chain)))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (double 3 chain)))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (double 3 chain))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (join 6 (double 3 chain) chain))))))))))))))
    (node (node
    (leaf (double 5 (join 10 (double 5 chain) (join 2 chain (join 1 chain (double 5 (double 5 chain)))))) (join 1 chain (join 28 (double 13 (join 2 chain (join 4 chain (join 2 (double 1 chain) chain)))) (double 1 chain))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain)))))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))) (join 1 chain (join 28 (double 13 (join 2 chain (join 4 chain (join 2 (double 1 chain) chain)))) (double 1 (double 1 chain)))))))))
    (node (node (node (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 2 chain (join 1 chain (join 3 chain (double 1 (double 1 chain))))))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 2 chain (join 1 chain (join 3 chain (double 1 chain)))))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 4 (double 4 (double 4 chain)))))))))))))
    (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (double 3 (double 3 chain)))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 4 (join 8 (double 4 chain) chain)))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 4 (double 4 (double 4 chain))))))))))))))
    (node (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (double 3 (double 3 chain)))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (double 3 chain)))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 2 (join 4 (double 2 chain) (double 6 chain))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 4 (double 4 (double 4 chain)))))))))))))
    (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (double 3 (double 3 chain)))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (join 6 (double 3 chain) chain)))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 4 (double 4 (double 4 chain)))))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))) (join 1 chain (double 7 (join 6 (double 3 chain) (join 2 chain (join 5 chain (join 6 chain (double 1 chain)))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (double 2 (double 2 chain)))))))))))))
    (node (node (node (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 3 chain (double 1 (double 1 chain))))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 3 chain (double 1 chain)))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (double 5 (join 2 chain (join 5 chain (double 4 chain)))))))))))
    (node (node (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 4 (join 2 chain (double 4 (double 4 chain)))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 1 chain (double 3 chain))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (double 3 chain))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (join 1 chain (double 3 chain)))))))))))))))
    (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 4 (join 2 chain (double 4 (double 4 chain)))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 1 chain (join 7 (double 3 chain) chain))))))))))))
    (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (double 3 (double 3 chain)))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (join 1 chain (double 3 chain))))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 4 (double 4 (double 4 chain)))))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 4 (double 4 chain)))))))))))))
    (node (node (node
    (leaf (join 28 (double 5 (join 10 (double 5 chain) (join 2 chain (join 1 chain (double 5 chain))))) (double 1 chain)) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 1 chain (double 3 chain))))))))))))
    (leaf (join 28 (double 5 (join 10 (double 5 chain) (join 2 chain (join 1 chain (double 5 chain))))) chain) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (join 1 chain (double 3 chain)))))))))))))
    (leaf (double 5 (join 10 (double 5 chain) (join 2 chain (join 1 chain (double 5 chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (double 5 (join 2 chain (join 5 chain (join 4 chain (double 2 chain))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (double 1 (join 1 chain (double 3 chain)))))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 4 (join 4 chain (double 1 chain)))))))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 4 chain (double 1 (double 1 chain))))))))))))))))
    (node
    (leaf (double 5 (double 5 (double 5 chain))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (double 5 chain)))))))
    (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (double 3 (join 2 chain (double 3 chain))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 10 (double 5 chain) chain)))))))
    (leaf (double 5 (join 10 (double 5 chain) chain)) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 10 (double 5 chain) (double 1 chain)))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 2 chain))))))) (join 1 chain (double 7 (join 6 (double 3 chain) (double 2 chain))))))
    (node (node (node
    (leaf (double 5 (double 5 (double 5 chain))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (double 3 (double 3 chain))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 8 (double 3 chain) chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))))
    (node
    (leaf (double 5 (double 5 (double 5 chain))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (double 3 (join 6 (double 3 chain) chain))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (double 3 chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (double 3 (double 3 (double 3 chain)))))))))))
    (node (node
    (leaf (double 5 (double 5 (double 5 chain))) (join 1 chain (double 7 (join 6 (double 3 chain) (double 2 chain)))))
    (leaf chain (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))))
    (leaf chain (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 1 (double 1 chain))))))))))))))

/-- **Chunk 411 passes the certificate test** at its node (word length 17, masks 46181 and
84890); kernel-evaluated. -/
theorem chunk411_ok : ok 17 46181 84890 chunk411 = true := by decide +kernel

/-- The depth of chunk 411: the longest branch below the root of the chunk has 19 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk411_depth : depth chunk411 = 19 := by decide +kernel

end Erdos1183.CertChunks
