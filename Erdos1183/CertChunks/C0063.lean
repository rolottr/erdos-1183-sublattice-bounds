module

public import Erdos1183.CertCore

/-!
# Certificate chunk 63 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001010010111001` of word length 15: the colour-`false` ranks are the mask `12651` and the
colour-`true` ranks the mask `20116`.  It has 214 leaves, 213 nodes and depth 26.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 63: the subtree below the word `001010010111001`. -/
public def chunk63 : Cert :=
    (node (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 2 (double 2 chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 4 (double 4 chain)))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 4 (double 4 (double 4 chain))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (double 5 (join 2 chain (double 5 (double 5 chain)))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 4 (double 4 (double 4 chain))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (double 2 chain))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (double 5 (join 2 chain (double 5 (double 5 chain))))))))
    (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 4 (double 4 (double 4 chain))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 chain))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain))))))))) (join 2 chain (double 5 (join 2 chain (double 5 (double 5 chain)))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 4 (double 4 (double 4 chain))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (double 4 (join 8 (double 4 chain) chain))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 1 (double 1 chain))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (double 1 chain)))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 1 chain)))))))))) (join 2 chain (double 5 (join 2 chain (double 5 (double 5 chain)))))))
    (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (double 9 (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 1 chain))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 14 (double 5 (join 8 (double 4 chain) chain)) chain))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (double 3 chain)))))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 14 (double 5 (join 8 (double 4 chain) chain)) (double 2 chain)))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 14 (double 5 (join 8 (double 4 chain) chain)) (join 2 chain (join 3 chain (double 1 (double 1 chain))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))
    (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 14 (double 5 (join 8 (double 4 chain) chain)) (join 2 chain (double 4 (join 3 chain (double 1 chain))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 4 chain (double 5 (join 10 (double 5 chain) chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))
    (node
    (leaf (double 8 (join 24 (double 8 (double 8 chain)) chain)) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 4 chain (double 5 (double 5 chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 3 chain (double 1 chain))))))))))))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 14 (double 5 (join 8 (double 4 chain) chain)) (join 2 chain (join 3 chain (double 2 (double 2 chain))))))))) (join 2 chain (double 7 (join 2 chain (double 7 (double 7 chain))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 14 (double 5 (join 8 (double 4 chain) chain)) (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (double 7 (join 2 chain (double 7 (join 14 (double 7 chain) chain))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 4 chain (double 5 (double 5 chain)))))))) (join 2 chain (double 5 (join 2 chain (join 10 (double 5 chain) chain)))))
    (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 1 (double 6 (double 6 chain)))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 1 chain))))))))))))))
    (node (node
    (leaf (join 1 chain (double 7 (double 7 (double 7 (double 7 chain))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain))))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 6 (join 12 (double 6 chain) chain))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 2 (double 2 chain))))))))))))))))
    (node
    (leaf (join 1 chain (double 7 (double 7 (double 7 (double 7 chain))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain))))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 14 (double 5 (join 8 (double 4 chain) chain)) (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 4 (join 4 chain (double 1 chain))))))))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 14 (double 5 (join 8 (double 4 chain) chain)) (join 2 chain (join 3 chain (double 1 chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 1 (double 1 chain)))))))))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 14 (double 5 (join 8 (double 4 chain) chain)) chain))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) chain)))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (double 3 chain))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 14 (double 5 (join 8 (double 4 chain) chain)) chain))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (double 3 chain))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 14 (double 5 (join 8 (double 4 chain) chain)) (join 2 chain (join 4 chain (double 1 chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 1 chain))))))))))))
    (node (node
    (leaf (double 8 (double 8 (double 8 chain))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))))
    (leaf (join 1 chain (double 7 (double 7 (join 14 (double 7 chain) chain)))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (double 7 (join 2 (double 1 chain) chain)))))))))))
    (node
    (leaf (double 8 (double 8 (double 8 chain))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 14 (double 5 (join 8 (double 4 chain) chain)) chain))))) (join 2 chain (double 5 (join 2 chain (join 10 (double 5 chain) (join 4 chain (join 2 chain (join 5 chain (double 1 chain))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 14 (double 5 (join 8 (double 4 chain) chain)) chain))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (double 2 (double 2 chain)))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 14 (double 5 (join 8 (double 4 chain) chain)) chain))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) chain)))))) (join 2 chain (double 5 (join 2 chain (double 5 (double 5 chain))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 (double 1 chain)))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 chain))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 chain))))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))
    (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) (join 5 chain (join 2 chain (join 3 chain (double 1 chain)))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))
    (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 4 (double 4 chain)))))))))))) (join 2 chain (join 2 chain (join 3 chain (double 11 (join 4 (double 2 chain) chain))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) (double 5 (double 5 chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (double 5 (double 5 chain)))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (double 11 (join 1 chain (join 6 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (join 2 chain (join 3 chain (double 11 (join 4 (double 2 chain) (join 3 chain (join 4 chain (join 1 chain (double 3 chain))))))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 4 (double 4 chain)))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 4 chain))))))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) (double 5 (double 5 chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 26 (double 11 (join 4 (double 2 chain) chain)) (double 1 chain))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 26 (double 11 (join 4 (double 2 chain) chain)) (double 1 (double 1 chain)))))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) (double 5 chain))))))) (join 2 chain (double 7 (join 2 chain (double 7 (double 7 chain))))))
    (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) (double 5 (double 5 chain)))))))) (join 2 chain (join 30 (double 7 (join 2 chain (double 7 (double 7 chain)))) chain)))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 1 chain (double 7 (join 1 chain (join 4 chain (join 6 (double 3 chain) chain)))))))))))) (join 2 chain (join 2 chain (join 3 chain (double 11 (join 4 (double 2 chain) (join 3 chain (join 4 chain (join 1 chain (double 3 chain)))))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) (double 5 (double 5 chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (double 3 chain)))))))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (double 1 (double 3 chain))))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (double 1 (join 6 (double 3 chain) chain)))))))))))))))))
    (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) (double 5 (double 5 chain)))))))) (join 2 chain (join 30 (double 7 (join 2 chain (double 7 (double 7 chain)))) (double 1 chain))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (double 11 (join 1 chain (join 6 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (double 2 (double 2 chain)))))))))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 1 chain (double 7 (join 1 chain (double 7 chain))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (double 2 (double 2 (double 2 chain)))))))))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))))) (join 2 chain (join 30 (double 7 (join 2 chain (double 7 (double 7 chain)))) (double 1 (double 1 chain)))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 chain))))))))))))) (join 2 chain (join 2 chain (join 3 chain (double 11 (join 4 (double 2 chain) (join 3 chain (join 4 chain (double 1 chain))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain)))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (double 3 (double 3 chain))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 chain))))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))
    (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (double 8 (double 8 chain)))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (double 5 chain))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) chain)))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (double 2 (double 5 chain))))))))))))
    (node
    (leaf (double 8 (double 8 (double 8 chain))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 10 (double 5 chain) chain))))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) chain)))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 10 (double 5 chain) (double 1 chain)))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 10 (double 5 chain) (double 1 (double 1 chain))))))))))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 chain))))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 2 chain))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) (double 5 chain))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) (double 5 (double 5 chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 3 chain))))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 3 (double 3 chain)))))))))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) (double 5 (double 5 chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (double 8 (join 1 chain (join 3 chain (join 5 chain (join 6 (double 3 chain) chain)))))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 3 (double 3 chain)))))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 3 (double 3 chain))))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (double 8 (double 8 (join 3 chain (double 8 chain)))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (double 8 (join 1 chain (join 3 chain (join 5 chain (join 6 (double 3 chain) (double 2 chain))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (double 5 (double 5 (double 5 chain)))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 3 (double 3 (double 3 chain))))))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (join 25 (double 8 (join 1 chain (join 3 chain (join 5 chain (join 6 (double 3 chain) chain))))) (double 1 (double 1 chain)))))))))))))
    (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) (double 5 (double 5 chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (double 11 (join 1 chain (join 6 chain (join 1 chain (join 4 (double 2 chain) (join 4 chain (join 3 chain (double 2 chain)))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 3 (double 3 chain))))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 32 (double 11 (join 1 chain (join 6 chain (join 1 chain (join 4 (double 2 chain) chain))))) chain))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 3 (double 3 (double 3 chain))))))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (double 11 (join 1 chain (join 6 chain (join 1 chain (join 4 (double 2 chain) chain))))))) (join 2 chain (join 2 chain (join 3 chain (double 11 (join 4 (double 2 chain) (join 3 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) chain)))))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 1 chain (double 7 (join 1 chain (double 7 chain))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 3 (join 6 (double 3 chain) chain))))))))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 1 chain (double 7 (join 1 chain (join 4 chain (join 3 chain (double 4 chain))))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) (double 1 chain))))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 3 (double 3 (double 3 chain)))))))))))))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) (double 5 (double 5 chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 3 chain (double 1 chain)))))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 3 chain (double 1 (double 1 chain))))))))))))))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) (double 5 chain))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) (double 5 (double 5 chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 3 chain)))))))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 3 (double 3 chain)))))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 3 chain)))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 6 (double 3 chain) chain))))))))))))) (join 2 chain (double 7 (join 2 chain (join 25 (double 7 (join 14 (double 7 chain) chain)) chain)))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 3 chain))))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 2 (join 2 chain (double 3 chain)))))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (double 2 (double 5 chain))))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (double 2 chain)))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 2 (double 2 chain))))))))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (double 1 (double 1 chain)))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (double 3 (double 3 chain)))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (double 9 (double 9 chain)))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 9 (double 3 (double 3 chain)) chain))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (join 2 (double 1 chain) chain))))))))))) (join 2 chain (double 7 (join 2 chain (join 21 (double 7 (double 7 chain)) chain))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (join 2 (double 1 chain) chain))))))))))) (join 2 chain (double 7 (join 2 chain (double 7 (join 14 (double 7 chain) chain)))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) (double 5 chain))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 9 (double 3 (double 3 chain)) chain))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (double 1 chain))))))))))) (join 2 chain (double 7 (join 2 chain (double 7 (join 14 (double 7 chain) chain)))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) chain)))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain)))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain)))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (double 3 (join 6 (double 3 chain) chain))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (double 9 (double 9 (join 7 chain (double 1 chain)))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (double 5 (join 2 chain (double 5 (double 5 chain)))))))
    (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 4 (join 4 chain (join 1 chain (double 4 chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (double 4 (join 8 (double 4 chain) chain))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (double 1 (double 1 chain))))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (join 13 (double 4 (join 8 (double 4 chain) chain)) chain)))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 2 (double 2 chain)))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (join 13 (double 4 (join 8 (double 4 chain) chain)) chain)))))))
    (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) (join 10 (double 5 chain) (double 1 chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (join 13 (double 4 (join 8 (double 4 chain) chain)) chain)))))))
    (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) (double 5 (double 5 chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (join 13 (double 4 (join 8 (double 4 chain) chain)) chain)))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain))))))))))))) (join 2 chain (join 2 chain (join 3 chain (double 11 (join 4 (double 2 chain) (join 3 chain (join 4 chain (join 1 chain (double 3 chain)))))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) (double 5 (double 5 chain)))))))) (join 2 chain (double 5 (join 2 chain (join 10 (double 5 chain) (join 4 chain (join 2 chain (double 5 chain))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain)))))))))))))) (join 2 chain (join 2 chain (join 3 chain (double 11 (join 4 (double 2 chain) (join 3 chain (join 4 chain (join 1 chain (double 3 chain))))))))))
    (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 7 (join 4 chain (join 6 (double 3 chain) chain))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 29 (double 11 (join 4 (double 2 chain) (join 3 chain (join 4 chain (join 1 chain (double 3 chain)))))) chain)))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 7 (join 4 chain (join 6 (double 3 chain) chain))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (join 13 (double 4 (join 8 (double 4 chain) chain)) (join 2 chain (join 4 chain (join 1 chain (join 3 chain (double 2 (double 2 chain))))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 24 (double 5 (join 8 (double 4 chain) (join 10 (double 5 chain) chain))) chain))))) (join 2 chain (join 33 (double 5 (join 2 chain (join 10 (double 5 chain) (join 4 chain (join 2 chain (double 5 chain)))))) (double 1 (double 1 chain)))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) (join 10 (double 5 chain) chain))))))) (join 2 chain (join 2 chain (join 3 chain (double 11 (join 4 (double 2 chain) (join 3 chain (double 4 chain))))))))))
    (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 7 (join 4 chain (join 3 chain (join 2 chain (double 1 chain))))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (join 13 (double 4 (join 8 (double 4 chain) chain)) chain)))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) (double 5 (double 5 chain)))))))) (join 2 chain (double 5 (join 2 chain (join 10 (double 5 chain) (join 4 chain (join 2 chain (double 5 chain))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain)))))))))))))) (join 2 chain (double 7 (join 2 chain (double 7 (join 14 (double 7 chain) chain))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 25 (double 5 (join 8 (double 4 chain) (join 10 (double 5 chain) chain))) chain))))) (join 2 chain (double 7 (join 2 chain (double 7 (join 14 (double 7 chain) chain)))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 7 (join 4 chain (join 3 chain (double 2 chain)))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (join 13 (double 4 (join 8 (double 4 chain) chain)) (join 2 chain (join 4 chain (join 1 chain (double 2 chain)))))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) (double 5 (double 5 chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (join 13 (double 4 (join 8 (double 4 chain) chain)) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) (join 10 (double 5 chain) chain))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (join 13 (double 4 (join 8 (double 4 chain) chain)) (join 2 chain (join 4 chain (join 1 chain (double 2 (double 2 chain)))))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) (double 5 (double 5 chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (join 13 (double 4 (join 8 (double 4 chain) chain)) chain)))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 7 (join 4 chain (join 6 (double 3 chain) chain))))))))))) (join 2 chain (join 2 chain (join 3 chain (double 11 (join 4 (double 2 chain) (join 3 chain (join 4 chain (join 1 chain (double 3 chain)))))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) (double 5 (double 5 chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (join 13 (double 4 (join 8 (double 4 chain) chain)) (join 2 chain (join 4 chain (double 3 chain))))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain)))))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (join 13 (double 4 (join 8 (double 4 chain) chain)) (join 2 chain (join 4 chain (double 1 (double 3 chain)))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain))))))))))))) (join 2 chain (double 7 (join 2 chain (double 7 (join 14 (double 7 chain) chain)))))))))
    (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) (double 5 (double 5 chain)))))))) (join 2 chain (join 2 chain (join 3 chain (double 11 (join 4 (double 2 chain) (join 3 chain (double 4 chain))))))))
    (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 7 (double 7 chain)))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (join 13 (double 4 (join 8 (double 4 chain) chain)) (join 2 chain (join 4 chain (join 1 chain (double 2 (double 2 chain))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (join 13 (double 4 (join 8 (double 4 chain) chain)) (join 2 chain (join 4 chain (join 1 chain (double 2 (double 2 (double 2 chain))))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))) (join 2 chain (double 7 (join 2 chain (double 7 (join 14 (double 7 chain) chain))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (join 13 (double 4 (join 8 (double 4 chain) chain)) (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 1 chain)))))))))))))) (join 2 chain (join 2 chain (join 3 chain (double 11 (join 4 (double 2 chain) (join 3 chain (join 4 chain (double 1 chain)))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))) (join 2 chain (join 2 chain (join 3 chain (double 11 (join 4 (double 2 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) chain))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))) (join 2 chain (join 2 chain (join 3 chain (double 11 (join 4 (double 2 chain) (join 3 chain (join 4 chain (join 2 (double 1 chain) chain))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (double 1 chain)))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (join 13 (double 4 (join 8 (double 4 chain) chain)) (join 2 chain (join 4 chain (double 1 (double 1 chain)))))))))))))))
    (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain)))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (double 3 chain))))))))))
    (node (node
    (leaf (double 8 (double 8 (double 8 chain))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) chain))))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (double 2 chain)))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 2 chain))))))))))))) (join 2 chain (double 5 (join 2 chain (join 10 (double 5 chain) (join 4 chain (double 5 chain)))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain)))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 chain))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) chain))))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) (double 5 chain))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (double 1 chain)))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 2 chain))))))))))) (join 2 chain (double 5 (join 2 chain (join 10 (double 5 chain) (join 4 chain (double 2 chain)))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (double 5 (join 2 chain (join 10 (double 5 chain) (join 4 chain (join 4 (double 2 chain) chain)))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (double 4 (join 8 (double 4 chain) (double 1 chain))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 1 chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (double 1 (double 1 chain))))))))))))))
    (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (double 1 (double 3 chain))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))))))
    (node (node
    (leaf (double 5 (join 1 chain (join 2 chain (join 10 (double 5 chain) chain)))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 6 (double 3 chain) chain)))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (join 1 chain (double 2 chain))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 6 (double 3 chain) (double 2 chain)))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (double 3 chain)))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (double 3 chain)))))) (join 2 chain (double 7 (join 2 chain (join 6 (double 3 chain) chain)))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 4 (double 4 chain)))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 6 (double 3 chain) (double 1 chain))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) chain)) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 6 (double 3 chain) (double 1 (double 1 chain)))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 2 (double 2 chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (node (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (double 3 (double 3 (double 3 chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 4 chain (join 1 chain (double 2 chain)))))))) (join 2 chain (double 5 (join 2 chain (double 5 (double 5 chain))))))))
    (node
    (leaf (double 5 (join 1 chain (join 2 chain (double 5 (double 5 chain))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 chain)))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (double 3 (double 3 (double 3 chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) chain)))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 3 chain)))))))) (join 2 chain (double 5 (join 2 chain (double 5 (double 5 chain)))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain))))))) (join 2 chain (double 5 (join 2 chain (double 5 chain))))))
    (node (node (node
    (leaf (double 5 (join 1 chain (join 2 chain (double 5 chain)))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (double 3 (double 3 (double 3 chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain)))))) (join 2 chain (double 5 (join 2 chain (double 5 (double 5 chain))))))))
    (node
    (leaf (double 5 (join 1 chain (join 2 chain (double 5 (double 5 chain))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (double 3 (double 3 (double 3 chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 chain)))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (double 3 (double 3 chain))))))) (join 2 chain (double 5 (join 2 chain (double 5 (double 5 chain)))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain))))))) (join 2 chain (double 5 (join 2 chain (double 5 chain))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 2 chain))))))) (join 2 chain (double 2 (double 7 chain)))))
    (node (node (node (node
    (leaf (join 18 (double 5 (join 1 chain (join 2 chain (double 5 chain)))) (double 1 (double 1 chain))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (leaf (join 18 (double 5 (join 1 chain (join 2 chain (double 5 chain)))) (double 1 chain)) (join 2 chain (double 5 (double 7 chain)))))
    (leaf (join 18 (double 5 (join 1 chain (join 2 chain (double 5 chain)))) chain) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain)))))))))
    (node
    (leaf (double 5 (join 1 chain (join 2 chain (join 10 (double 5 chain) chain)))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))))))
    (leaf (double 5 (join 1 chain (join 2 chain (double 5 chain)))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) chain)) (join 2 chain (double 7 (join 2 chain (join 3 chain (join 2 chain (double 1 chain))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 3 chain (double 1 (double 1 chain))))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 4 (double 4 chain)))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (double 4 chain)))))))
    (node (node
    (leaf (double 5 (join 1 chain (join 2 chain (double 5 chain)))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (join 9 (double 4 chain) chain)))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 3 chain (double 2 (double 2 chain))))))))) (join 2 chain (join 2 chain (join 3 chain (double 4 (double 4 (double 4 chain))))))))
    (node
    (leaf (double 5 (join 1 chain (join 2 chain (double 5 (double 5 chain))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 1 chain (join 9 (double 4 chain) chain)))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (join 2 chain (join 3 chain (double 4 (double 4 (double 4 chain))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 3 chain (double 1 chain)))))))) (join 2 chain (double 5 (join 2 chain (double 5 chain)))))))
    (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 4 (double 4 chain)))))) (join 2 chain (join 2 chain (double 3 (join 3 chain (double 4 chain))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 chain))))))) (join 2 chain (join 2 chain (double 3 (join 3 chain (join 8 (double 4 chain) chain)))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 9 (double 4 chain) (double 2 chain)))))) (join 2 chain (join 2 chain (join 14 (double 3 (join 3 chain (double 4 chain))) chain))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (double 3 chain)))))))) (join 2 chain (join 2 chain (join 14 (double 3 (join 3 chain (double 4 chain))) chain))))
    (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 9 (double 4 chain) (join 2 chain (join 4 chain (double 1 chain)))))))) (join 2 chain (join 2 chain (join 14 (double 3 (join 3 chain (double 4 chain))) (join 2 chain (double 1 chain))))))
    (node (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (double 11 (join 1 chain (join 2 chain (double 4 chain)))))) (join 2 chain (join 2 chain (join 3 chain (double 4 (join 11 (double 4 chain) chain))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 9 (double 4 chain) (join 2 chain (join 4 chain (double 3 chain)))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 7 chain))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 9 (double 4 chain) chain))))) (join 2 chain (double 7 (join 2 chain (double 7 chain)))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 9 (double 4 chain) (join 2 chain (join 4 chain (join 1 chain (double 2 chain))))))))) (join 2 chain (double 7 (join 2 chain (join 3 chain (join 11 (double 4 chain) chain))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 9 (double 4 chain) chain))))) (join 2 chain (double 7 (join 2 chain (join 3 chain (join 11 (double 4 chain) chain))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 9 (double 4 chain) chain))))) (join 2 chain (join 2 chain (join 3 chain (double 4 (double 4 (join 3 chain (double 4 chain))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 9 (double 4 chain) chain))))) (join 2 chain (join 2 chain (join 14 (double 3 (join 3 chain (double 4 chain))) (double 2 (double 2 chain)))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 9 (double 4 chain) chain))))) (join 2 chain (join 2 chain (join 14 (double 3 (join 3 chain (double 4 chain))) (join 2 chain (double 1 (double 1 chain)))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 4 chain))))) (join 2 chain (join 2 chain (join 3 chain (double 4 (double 4 chain))))))))
    (node (node (node (node
    (leaf (join 18 (double 5 (join 1 chain (join 2 chain (double 5 chain)))) (double 1 (double 1 chain))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (leaf (join 18 (double 5 (join 1 chain (join 2 chain (double 5 chain)))) (double 1 chain)) (join 2 chain (double 7 (join 2 chain (join 6 (double 3 chain) chain))))))
    (leaf (join 18 (double 5 (join 1 chain (join 2 chain (double 5 chain)))) chain) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain)))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 4 (double 4 chain)))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (double 2 chain)))))))))
    (leaf (double 5 (join 1 chain (join 2 chain (double 5 chain)))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))))))
    (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 4 (double 4 chain)))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 chain))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain))))))))
    (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 4 (double 4 chain)))))) (join 2 chain (join 2 chain (join 3 chain (double 4 (double 4 chain))))))
    (leaf (join 1 chain (join 4 (double 2 chain) chain)) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))
    (leaf (join 1 chain (join 4 (double 2 chain) chain)) (join 2 chain (double 5 (join 2 chain (join 5 chain (double 1 chain))))))))

/-- **Chunk 63 passes the certificate test** at its node (word length 15, masks 12651 and
20116); kernel-evaluated. -/
theorem chunk63_ok : ok 15 12651 20116 chunk63 = true := by decide +kernel

/-- The depth of chunk 63: the longest branch below the root of the chunk has 26 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk63_depth : depth chunk63 = 26 := by decide +kernel

end Erdos1183.CertChunks
