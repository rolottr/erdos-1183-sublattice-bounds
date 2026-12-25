module

public import Erdos1183.CertCore

/-!
# Certificate chunk 165 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001100101110011` of word length 15: the colour-`false` ranks are the mask `6323` and the
colour-`true` ranks the mask `26444`.  It has 146 leaves, 145 nodes and depth 20.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 165: the subtree below the word `001100101110011`. -/
public def chunk165 : Cert :=
    (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 3 chain (double 1 (double 1 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 3 chain (double 1 chain)))))))) (join 2 chain (double 4 (double 4 (double 4 chain))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 4 chain))))) (join 2 chain (double 4 (double 4 chain)))))
    (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 3 chain (join 2 chain (double 1 (double 1 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 3 chain (double 2 (double 2 chain))))))))) (join 2 chain (double 7 (join 1 chain (join 6 (double 3 chain) chain)))))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 4 (double 4 (double 4 chain))))))) (join 2 chain (double 7 (join 1 chain (join 6 (double 3 chain) chain)))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 4 (join 8 (double 4 chain) chain)))))) (join 2 chain (double 7 (join 1 chain (join 6 (double 3 chain) chain))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 4 (double 4 (double 4 chain))))))) (join 2 chain (join 18 (double 7 (join 1 chain (join 6 (double 3 chain) chain))) (double 1 chain))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 3 chain (join 2 chain (double 1 chain))))))))) (join 2 chain (join 18 (double 7 (join 1 chain (join 6 (double 3 chain) chain))) (double 1 (double 1 chain)))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (double 3 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 9 (double 3 (double 3 chain)) chain)))))))
    (leaf chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 9 (double 3 (double 3 chain)) (double 1 chain)))))))))))
    (leaf chain (join 2 chain (double 4 (double 4 (double 4 chain)))))) (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (double 1 (double 1 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (double 1 chain)))))))) (join 2 chain (double 4 (double 4 chain)))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 4 (double 4 chain)))))) (join 2 chain (join 1 chain (double 3 (join 3 chain (double 4 chain)))))))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (double 3 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) chain))))))) (join 2 chain (double 4 (double 4 chain)))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))))))
    (leaf chain (join 2 chain (double 4 (double 4 chain))))))) (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (double 1 (double 1 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 1 chain))))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 4 (join 4 chain (double 1 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 5 (join 2 (double 1 chain) chain)))))))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (double 1 (join 1 chain (double 3 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) chain))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (join 1 chain (join 4 chain (double 2 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) chain))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 10 (double 5 chain) (double 3 chain)))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) chain))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 10 (double 5 chain) (double 3 chain)))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) (join 3 chain (join 2 chain (double 1 chain))))))))))))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 4 (double 4 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) chain))))))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 10 (double 5 chain) (double 3 (join 1 chain (double 3 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) chain))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 (double 1 chain) (double 4 (double 4 chain))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 10 (double 5 chain) (join 7 (double 3 chain) chain)))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) (double 3 (double 3 chain))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 10 (double 5 chain) (double 3 chain)))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) (double 3 chain)))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 4 (double 5 chain)))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) (join 3 chain (double 1 chain))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) (join 3 chain (double 1 (double 1 chain)))))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (double 2 (double 2 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) chain))))))
    (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 1 (double 1 chain)))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) chain))))))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) chain))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 2 (double 2 chain)))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) chain))))))
    (node
    (leaf (join 1 chain (join 3 chain (double 7 (join 1 chain (join 6 chain (join 5 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (double 7 chain)))))))))
    (leaf (join 1 chain (join 3 chain (double 7 (join 1 chain (join 6 chain (join 5 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) (join 2 chain (join 1 chain (join 4 chain (join 2 chain (double 1 chain))))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 1 chain))))))))))) (join 2 chain (double 6 (double 6 (join 1 chain (double 6 chain))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 10 (double 5 chain) (double 3 (double 3 chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) chain))))))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) chain))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 4 (join 8 (double 4 chain) chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) (double 3 (double 3 chain)))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (double 6 (double 6 chain))))) (join 2 chain (double 6 (double 6 chain)))))))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 10 (double 5 chain) (double 3 (double 3 chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) chain))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 2 (double 2 chain)))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) (join 2 chain (join 1 chain (double 2 chain)))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 5 (join 1 chain (double 5 (double 5 chain))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 2 chain))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (double 5 chain))))))))) (join 2 chain (double 6 (double 6 (join 1 chain (double 6 chain))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 10 (double 5 chain) (double 3 (double 3 chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) (double 3 chain)))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (double 6 (double 6 (double 6 chain)))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) (join 2 chain (join 1 chain (join 2 chain (double 1 chain))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 5 (join 1 chain (double 5 (double 5 chain)))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (double 2 (double 2 chain)))))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 21 (double 5 (join 1 chain (double 5 (double 5 chain)))) chain))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (join 2 chain (double 1 chain)))))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 5 (join 1 chain (double 5 (double 5 (double 5 chain))))))))))))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (double 1 (double 3 chain))))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (double 3 chain)))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 5 (join 1 chain (double 5 (double 5 (double 5 chain)))))))))))
    (node
    (leaf (double 11 (join 1 chain (join 4 chain (join 2 chain (join 5 chain (join 4 chain (join 1 chain (double 3 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 6 (double 3 chain) chain)))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 5 (join 1 chain (double 5 (double 5 (double 5 chain)))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 5 (join 1 chain (double 5 (join 10 (double 5 chain) chain))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 5 (join 1 chain (join 15 (double 5 (double 5 chain)) chain))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) (join 2 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 4 (double 4 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) (join 2 chain (double 1 chain))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 11 (double 5 (join 2 (double 1 chain) chain)) (join 2 chain (double 1 (double 1 chain)))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (double 1 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 1 (double 5 chain)))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 chain))))) (join 2 chain (double 4 (double 4 (double 4 chain))))))
    (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (double 1 (double 1 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (double 1 chain))))))))) (join 2 chain (double 4 (double 4 chain)))))
    (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))) (join 2 chain (double 7 (join 1 chain (join 3 chain (join 4 (double 2 chain) chain))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 chain))))))))))) (join 2 chain (double 7 (join 1 chain (join 3 chain (join 4 (double 2 chain) chain))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (join 5 chain (join 2 chain (join 3 chain (double 1 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 5 (join 2 (double 1 chain) (double 5 chain))))))))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (double 4 (double 4 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 17 (double 5 (join 2 (double 1 chain) (double 5 chain))) chain))))))
    (leaf (join 1 chain (join 3 chain (double 7 (join 1 chain (join 6 chain (join 1 chain (join 4 chain (double 3 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 5 (join 2 (double 1 chain) (double 5 (double 5 chain))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (double 4 (double 4 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 17 (double 5 (join 2 (double 1 chain) (double 5 chain))) chain))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 5 (join 2 (double 1 chain) (double 5 (double 5 chain))))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (double 5 chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 17 (double 5 (join 2 (double 1 chain) (double 5 chain))) chain))))))
    (node
    (leaf (join 1 chain (join 3 chain (double 7 (join 1 chain (join 6 chain (join 1 chain (join 4 chain (double 3 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 17 (double 5 (join 2 (double 1 chain) (double 5 chain))) chain))))))
    (node
    (leaf (join 1 chain (join 3 chain (double 7 (double 7 chain)))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 17 (double 5 (join 2 (double 1 chain) (double 5 chain))) (join 2 chain (double 1 chain))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 17 (double 5 (join 2 (double 1 chain) (double 5 chain))) (join 2 chain (double 1 (double 1 chain)))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 chain))))))))))) (join 2 chain (join 22 (double 7 (join 1 chain (join 3 chain (join 4 (double 2 chain) chain)))) (double 1 chain)))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (double 3 chain)))))))) (join 2 chain (join 1 chain (double 3 (join 3 chain (join 8 (double 4 chain) (double 3 chain))))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 chain))))))))))) (join 2 chain (double 7 (join 1 chain (join 3 chain (join 4 (double 2 chain) chain))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 chain))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 5 (join 2 (double 1 chain) chain)))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (double 3 (join 2 chain (double 3 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 17 (double 5 (join 2 (double 1 chain) chain)) chain))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 5 (join 2 (double 1 chain) (double 5 chain)))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 2 chain)))))))))) (join 2 chain (double 7 (join 1 chain (double 7 (join 3 chain (double 2 chain))))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (double 1 (double 7 (double 7 chain))))) (join 2 chain (join 1 chain (double 3 (join 3 chain (join 8 (double 4 chain) (double 3 chain)))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 8 (double 3 chain) chain)))))))) (join 2 chain (join 1 chain (double 3 (join 3 chain (join 8 (double 4 chain) (double 3 (double 3 chain)))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (double 3 chain)))))))) (join 2 chain (join 1 chain (double 3 (join 3 chain (join 8 (double 4 chain) (join 6 (double 3 chain) chain))))))))
    (leaf chain (join 2 chain (double 7 (join 1 chain (double 7 (join 3 chain (double 2 chain))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (double 1 (double 1 chain)))))))))))) (join 2 chain (double 1 (double 6 (double 6 chain)))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (double 1 chain))))))))))) (join 2 chain (double 4 (double 4 (join 4 chain (join 3 chain (double 4 chain))))))))
    (leaf chain (join 2 chain (double 4 (double 7 (join 8 (double 4 chain) chain)))))) (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (double 3 (double 3 chain))))))))) (join 2 chain (double 6 (join 13 (double 1 (double 6 chain)) chain))))
    (leaf chain (join 2 chain (double 4 (double 4 (join 4 chain (join 3 chain (double 4 chain))))))))
    (leaf chain (join 2 chain (double 4 (double 7 (join 8 (double 4 chain) chain)))))))
    (leaf chain (join 2 chain (double 7 (join 1 chain (join 3 chain (join 4 (double 2 chain) (join 3 chain (double 1 chain)))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (double 2 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 2 (double 2 chain)))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 3 chain (double 1 (double 1 chain))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 6 (double 2 (double 2 chain)) chain))))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (double 4 (join 3 chain (double 1 chain))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 6 (double 2 (double 2 chain)) chain))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (double 5 chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 6 (double 2 (double 2 chain)) chain))))))))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (double 4 (double 4 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 6 (double 2 (double 2 chain)) chain))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (double 5 (double 5 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 6 (double 2 (double 2 chain)) chain))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 1 chain (double 3 chain))))))))))) (join 2 chain (double 7 (join 1 chain (double 7 (double 7 chain))))))))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (double 5 (double 5 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 6 (double 2 (double 2 chain)) (join 1 chain (join 4 chain (join 3 chain (double 1 chain))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))))) (join 2 chain (double 7 (join 1 chain (double 7 (double 7 chain)))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 6 (double 2 (double 2 chain)) (join 1 chain (join 4 chain (join 3 chain (double 1 (double 1 chain)))))))))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 3 chain (double 2 (double 2 chain))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 6 (double 2 (double 2 chain)) chain))))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (double 7 (join 1 chain (join 6 chain (join 5 chain (join 2 chain (join 3 chain (double 1 chain))))))))) (join 2 chain (double 7 (join 1 chain (join 3 chain (join 4 (double 2 chain) chain))))))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 1 chain (double 3 (join 6 (double 3 chain) chain)))))))))))) (join 2 chain (join 25 (double 7 (join 1 chain (join 3 chain (join 4 (double 2 chain) chain)))) chain)))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 1 chain (double 3 (double 3 chain)))))))))))) (join 2 chain (double 6 (double 6 (double 6 (double 6 chain)))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))))) (join 2 chain (double 7 (join 1 chain (double 7 (double 7 chain))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (double 7 chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 5 (join 1 chain (double 5 chain))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 1 chain (double 3 (double 3 chain)))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 6 (double 2 (double 2 chain)) (join 1 chain (join 4 chain (double 3 chain)))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))))) (join 2 chain (double 7 (join 1 chain (double 7 (double 7 chain)))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 1 (double 1 chain)))))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 6 (double 2 (double 2 chain)) (join 1 chain (join 4 chain (join 2 chain (double 1 chain))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 1 chain))))))))))))) (join 2 chain (double 6 (double 6 (double 6 (double 6 chain)))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))))) (join 2 chain (double 7 (join 1 chain (double 7 (double 7 chain)))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))))) (join 2 chain (double 11 (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 2 (double 2 chain)))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 6 (double 2 (double 2 chain)) (join 1 chain (join 4 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 3 chain (double 1 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 1 (double 5 (join 1 chain (double 5 chain)))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 6 (double 2 (double 2 chain)) chain))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 1 chain)))))))))))) (join 2 chain (double 4 (join 11 (double 4 chain) (join 2 chain (double 4 chain)))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (double 3 chain))))))))) (join 2 chain (join 1 chain (double 3 (join 3 chain (join 8 (double 4 chain) (double 3 (double 3 chain)))))))))
    (leaf chain (join 2 chain (double 6 (double 6 (join 1 chain (double 5 chain))))))) (node (node
    (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 1 chain (join 3 chain (double 1 (double 1 chain))))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 6 (double 2 (double 2 chain)) chain))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (join 10 (double 5 chain) chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 5 (join 2 (double 1 chain) (join 4 chain (join 1 chain (double 4 chain)))))))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (double 4 (double 4 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 6 (double 2 (double 2 chain)) (double 4 chain)))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 1 chain (double 3 chain))))))))))) (join 2 chain (double 7 (join 1 chain (join 3 chain (join 4 (double 2 chain) (join 3 chain (join 4 chain (double 3 chain))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 8 (double 4 chain) (double 2 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 6 (double 2 (double 2 chain)) (join 8 (double 4 chain) chain)))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (double 5 (double 5 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 6 (double 2 (double 2 chain)) (join 8 (double 4 chain) chain)))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 8 (double 4 chain) chain))))))))) (join 2 chain (double 4 (join 11 (double 4 chain) (join 2 chain (double 4 (double 4 chain))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (double 4 chain))))))))) (join 2 chain (double 4 (join 11 (double 4 chain) (join 2 chain (double 4 chain))))))))
    (leaf chain (join 2 chain (join 1 chain (double 3 (join 3 chain (join 8 (double 4 chain) (double 3 (double 3 chain)))))))))
    (leaf chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 1 (double 5 (join 1 chain (double 5 chain))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 16 (double 5 chain) (double 1 chain)))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 6 (double 2 (double 2 chain)) chain))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 16 (double 5 chain) chain))))) (join 2 chain (double 6 (double 6 (join 1 chain (double 5 chain)))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 chain))))) (join 2 chain (double 7 (join 1 chain (double 7 (join 3 chain (double 2 chain))))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 6 (double 3 chain) (double 1 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 6 (double 2 (double 2 chain)) chain))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 6 (double 3 chain) chain))))))))) (join 2 chain (join 1 chain (double 3 (join 3 chain (join 8 (double 4 chain) (double 3 (double 3 chain)))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (double 3 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 2 (join 4 (double 2 chain) (double 3 chain)))))))))))
    (leaf chain (join 2 chain (double 7 (join 1 chain (double 7 (join 3 chain (double 2 chain))))))))))
    (leaf chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 2 (double 2 (double 2 chain)))))))))))))
    (leaf chain (join 2 chain (double 4 (double 4 chain))))))
    (leaf chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 1 (double 1 chain)))))))))))

/-- **Chunk 165 passes the certificate test** at its node (word length 15, masks 6323 and
26444); kernel-evaluated. -/
theorem chunk165_ok : ok 15 6323 26444 chunk165 = true := by decide +kernel

/-- The depth of chunk 165: the longest branch below the root of the chunk has 20 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk165_depth : depth chunk165 = 20 := by decide +kernel

end Erdos1183.CertChunks
