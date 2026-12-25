module

public import Erdos1183.CertCore

/-!
# Certificate chunk 100 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00101100111011` of word length 14: the colour-`false` ranks are the mask `2251` and the
colour-`true` ranks the mask `14132`.  It has 313 leaves, 312 nodes and depth 33.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 100: the subtree below the word `00101100111011`. -/
public def chunk100 : Cert :=
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (double 1 (double 1 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) chain))))))
    (leaf (join 1 chain (join 2 chain (join 12 (double 4 (double 4 chain)) chain))) (join 2 chain (join 2 chain (double 4 (double 4 chain))))))
    (leaf (join 1 chain (join 2 chain (double 4 (double 4 chain)))) (join 2 chain (join 2 chain (double 4 (double 4 chain))))))
    (node (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (double 1 (double 1 chain)))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (double 3 chain)))))))
    (node (node
    (leaf (join 1 chain (double 5 (double 5 (double 5 chain)))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) chain)))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (double 2 (double 2 (double 2 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) chain)))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (double 3 (double 3 (double 3 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) chain)))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (double 1 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 chain (double 1 chain))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 2 chain (double 1 chain))))))))))) (join 2 chain (double 7 (join 6 (double 3 chain) (join 4 chain (join 3 chain (double 4 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) chain))))))) (join 2 chain (double 3 (double 7 (join 3 chain (double 7 chain)))))))
    (node (node (node
    (leaf (double 11 (join 6 (double 3 chain) (join 1 chain (join 7 chain (double 2 (double 2 chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))
    (node (node
    (leaf (join 1 chain (double 13 (join 2 chain (join 8 (double 4 chain) (double 3 (double 3 chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (double 5 (join 4 chain (join 1 chain (double 2 chain))))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (double 5 chain)))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (double 5 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 10 (double 5 chain) chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 10 (double 5 chain) (double 1 chain)))))))))))))))
    (node
    (leaf (join 1 chain (double 13 (join 2 chain (join 8 (double 4 chain) (double 3 (double 3 chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (double 5 (double 5 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (double 1 chain))))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (double 9 (double 9 (join 4 chain (join 5 chain (double 2 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (double 5 (double 5 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (double 7 (join 23 (double 7 chain) chain))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))) (join 2 chain (join 2 chain (join 1 chain (double 7 (join 23 (double 7 chain) chain))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (double 2 (join 2 chain (join 10 (double 5 chain) (double 2 chain)))))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 3 chain (double 1 (double 1 chain))))))))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 3 chain (double 1 chain)))))))))))))) (join 2 chain (join 2 chain (join 1 chain (double 7 (double 7 (double 7 (double 7 chain)))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (double 3 (join 26 (double 3 (join 3 chain (double 10 chain))) chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (double 13 (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (double 3 (double 3 (join 3 chain (double 10 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 chain (double 5 (double 5 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))) (join 2 chain (join 2 chain (join 1 chain (double 7 (double 7 (double 7 (double 7 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (double 2 (join 2 chain (double 5 (double 5 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 (join 3 chain (double 1 chain))))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (double 1 (double 1 chain)))))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (double 2 chain)))))))))) (join 2 chain (join 2 chain (join 1 chain (double 7 (join 14 (double 7 chain) (double 2 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) chain))))))) (join 2 chain (double 3 (double 7 (join 3 chain (double 7 chain))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 3 chain (double 1 (double 1 chain)))))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (join 4 chain (join 1 chain (join 3 chain (double 1 chain))))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 4 (double 4 (double 4 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (double 4 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 4 (double 4 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) chain))))))) (join 2 chain (double 3 (double 7 (join 3 chain (double 7 chain)))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) (double 5 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 1 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 4 (double 4 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 1 (double 1 chain)))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (double 2 (double 2 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (double 2 (double 2 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))
    (node
    (leaf (join 1 chain (double 5 (double 5 (double 5 chain)))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) chain)))))))
    (node (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (double 1 (double 1 chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (double 1 chain)))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (double 1 chain))))) (join 2 chain (join 2 chain (double 5 (join 1 chain (double 5 (double 5 chain))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) chain)))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (double 2 (double 2 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) chain)))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (double 4 (double 4 (double 4 chain))))))))) (join 2 chain (double 8 (join 2 chain (double 1 (double 8 chain))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 2 chain (double 1 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (double 9 (join 2 chain (join 3 chain (join 4 chain (double 1 chain))))))))))))))
    (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (double 1 (double 3 chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (double 3 chain))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (double 4 (double 4 (double 4 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 6 (double 3 chain) chain))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (double 3 chain))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (double 3 (double 3 chain)))))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (double 4 (double 4 (double 4 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 6 (double 3 chain) chain))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (double 3 chain))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (double 4 (double 4 (double 4 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 6 (double 3 chain) (double 1 chain)))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) chain))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 6 (double 3 chain) (double 1 (double 1 chain))))))))))))))))
    (node (node (node
    (leaf (double 11 (join 6 (double 3 chain) (join 1 chain (join 4 chain (join 3 chain (join 2 chain (double 1 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) chain)))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (join 13 (double 5 chain) (double 1 (double 1 chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) chain)))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 (double 3 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) chain)))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (double 5 (join 1 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) chain)))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (double 5 (join 1 chain (join 4 chain (join 1 chain (double 2 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 4 chain (double 1 chain)))))))))))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 chain))))))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 (double 3 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) chain))))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (join 13 (double 5 chain) (join 1 chain (join 4 chain (double 1 (double 1 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (double 1 chain)))))))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (join 2 (double 1 chain) chain)))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (join 13 (double 5 chain) (join 1 chain (join 4 chain (double 1 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 5 (join 4 chain (double 5 (double 5 chain)))))))))))))
    (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (join 2 (double 1 chain) chain)))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (join 19 (double 5 chain) chain)))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 5 (join 4 chain (double 5 (double 5 chain))))))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (join 2 (double 1 chain) chain)))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (double 5 chain)))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (double 5 (join 3 chain (join 5 chain (join 3 chain (double 1 chain)))))))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (join 2 (double 1 chain) chain)))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (join 13 (double 5 chain) chain)))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 5 (join 4 chain (double 5 (double 5 chain))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (join 13 (double 5 chain) chain)))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (double 2 (double 2 chain)))))))))))))))
    (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (join 2 (double 1 chain) chain)))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (join 13 (double 5 chain) chain)))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 5 (join 4 chain (double 5 (double 5 chain))))))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (double 4 (join 3 chain (double 1 chain)))))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (join 13 (double 5 chain) chain)))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (double 1 (double 1 chain))))))))))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (join 13 (double 5 chain) chain)))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (double 1 (double 1 chain))))))))))))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (double 5 (join 1 chain (join 4 chain (join 1 chain (double 2 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (double 5 chain))))))))))
    (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (double 5 (double 5 chain))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 10 (double 5 chain) chain))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (join 16 (double 5 chain) chain)))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 (double 3 chain))))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (double 5 chain)))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 5 (join 4 chain (double 5 chain)))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (join 13 (double 5 chain) (join 4 chain (double 1 (double 1 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 10 (double 5 chain) (double 1 chain)))))))))))
    (node
    (leaf (double 11 (join 6 (double 3 chain) (join 1 chain (join 4 chain (join 3 chain (join 2 chain (join 1 chain (join 6 chain (double 2 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 10 (double 5 chain) (join 2 (double 1 chain) chain)))))))))))
    (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (double 5 (join 1 chain (join 4 chain (join 1 chain (join 2 chain (join 5 chain (join 4 chain (double 1 chain))))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 10 (double 5 chain) (join 2 (double 1 chain) chain)))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (double 6 (double 6 (join 5 chain (join 12 (double 6 chain) chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 10 (double 5 chain) (join 2 (double 1 chain) chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (double 6 (double 6 (join 5 chain (double 6 chain))))))))) (join 2 chain (double 11 (double 11 (join 2 chain (join 5 chain (join 1 chain (double 5 chain))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (join 13 (double 5 chain) (join 4 chain (join 2 (double 1 chain) chain)))))) (join 2 chain (join 2 chain (join 1 chain (double 7 (double 7 (double 7 (double 7 chain)))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (join 13 (double 5 chain) (join 4 chain (double 1 chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 10 (double 5 chain) (join 2 (double 1 chain) (join 4 chain (double 1 chain))))))))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (join 13 (double 5 chain) (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 10 (double 5 chain) (join 2 (double 1 chain) chain)))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (join 13 (double 5 chain) (join 4 chain (join 1 chain (join 2 chain (double 1 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (double 7 (double 7 (double 7 (double 7 chain)))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (double 6 (join 23 (double 6 (join 5 chain (double 6 chain))) chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 10 (double 5 chain) (join 2 (double 1 chain) (double 3 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (double 6 (double 6 (join 5 chain (double 6 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 5 (join 4 chain (double 5 (join 2 chain (double 5 chain)))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (join 13 (double 5 chain) chain)))) (join 2 chain (join 2 chain (join 1 chain (double 7 (double 7 (double 7 (double 7 chain))))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (join 13 (double 5 chain) (join 4 chain (join 1 chain (double 2 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 5 (join 4 chain (join 12 (double 5 chain) chain))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (double 6 (double 6 (join 5 chain (double 6 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 23 (double 5 (join 4 chain (join 12 (double 5 chain) chain))) chain))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (join 13 (double 5 chain) chain)))) (join 2 chain (join 2 chain (join 1 chain (double 7 (double 7 (double 7 (double 7 chain)))))))))))
    (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (join 13 (double 5 chain) (double 4 chain))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 5 (join 4 chain (join 12 (double 5 chain) chain))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (double 6 (double 6 (join 5 chain (double 6 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 22 (double 5 (join 4 chain (join 12 (double 5 chain) chain))) chain))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (join 13 (double 5 chain) chain)))) (join 2 chain (join 2 chain (join 1 chain (double 7 (double 7 (double 7 (double 7 chain))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (join 13 (double 5 chain) chain)))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 5 (join 4 chain (join 12 (double 5 chain) (double 1 chain))))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (join 13 (double 5 chain) chain)))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (double 2 (double 2 chain)))))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (double 5 chain)))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 10 (double 5 chain) (double 1 (double 1 chain))))))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (double 1 (join 1 chain (double 5 (double 5 chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) chain)))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 (double 3 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) chain)))))))))
    (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (double 4 (double 4 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 chain))))))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (double 5 (double 5 chain))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 8 (double 4 chain) chain))))))))))))
    (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 3 chain))))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (join 15 (double 5 (double 5 chain)) (double 3 chain))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 5 (join 4 chain (double 5 (double 5 chain))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (join 15 (double 5 (double 5 chain)) chain)))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 (double 4 chain))))))))))))))))
    (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (double 5 (join 1 chain (join 4 chain (join 1 chain (join 8 (double 4 chain) chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 3 chain (double 1 chain)))))))))))))))
    (node (node
    (leaf (double 11 (double 11 (join 6 (double 3 chain) chain))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) chain)))))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (join 19 (double 5 (join 1 chain (join 4 chain (join 1 chain (double 4 chain))))) chain)))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 5 (join 4 chain (double 5 (double 5 chain))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (double 5 (join 1 chain (join 4 chain (join 1 chain (double 4 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 (double 4 chain)))))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (double 5 (double 5 chain))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 3 chain (double 1 (double 1 chain))))))))))))))))))))
    (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 (double 3 chain))))))) (join 2 chain (double 6 (double 11 chain))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 9 (double 3 (double 3 chain)) (double 2 chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 2 chain))))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (double 5 (double 5 chain))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 (double 3 chain)))))))))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 (double 3 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 chain))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 chain)))))) (join 2 chain (join 30 (double 6 (double 11 chain)) (double 1 chain)))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (double 5 (double 5 chain))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (double 1 chain)))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (double 1 (double 1 chain))))))))))))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (double 2 (double 2 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (double 2 chain)))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (double 1 (double 1 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 4 (double 2 chain) chain)))))))))))
    (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) (double 4 (join 3 chain (double 1 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 4 (double 2 chain) chain)))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (double 8 (join 2 chain (double 8 (double 8 chain)))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (join 2 chain (join 1 chain (double 7 (double 7 (join 14 (double 7 chain) chain))))))))
    (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (double 5 (join 1 chain (join 4 chain (join 3 chain (join 2 chain (join 3 chain (double 1 chain)))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 4 (double 2 chain) chain)))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (double 5 chain)))) (join 2 chain (double 8 (join 2 chain (double 8 (double 8 chain)))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (double 8 (join 2 chain (double 8 (double 8 chain)))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (double 1 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (double 1 chain)))))))))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 4 (double 2 chain) chain)))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 2 chain (double 1 chain)))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) (double 3 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 (double 3 chain))))))))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (double 2 chain))))))))) (join 2 chain (double 8 (join 2 chain (join 17 (double 1 (double 8 chain)) chain)))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) (double 3 (double 3 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 (double 3 chain)))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (double 1 (double 1 chain))))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 4 (join 8 (double 4 chain) chain)))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (double 1 chain)))))))))) (join 2 chain (double 8 (join 2 chain (double 8 (double 8 chain)))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) (double 4 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 2 chain (double 1 (double 1 chain)))))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 (double 3 chain)))))))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (double 2 (double 2 chain))))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) chain))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 2 chain (double 1 chain))))))))))) (join 2 chain (join 2 chain (join 1 chain (double 7 (double 7 (double 7 (double 7 chain))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 (double 3 (double 3 chain)))))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))) (join 2 chain (double 8 (join 2 chain (double 8 (double 8 chain)))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (double 4 (double 4 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 3 chain (double 1 chain))))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 3 chain (double 1 (double 1 chain)))))))))))))))))))
    (node (node (node
    (leaf (double 16 (join 1 chain (join 15 (double 5 (double 5 chain)) (double 1 chain)))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 4 (double 2 chain) chain)))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (join 15 (double 5 chain) chain)))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 5 (join 4 chain (double 5 chain)))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (double 5 chain)))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (double 5 (join 3 chain (double 2 chain)))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 6 (double 3 chain) (double 1 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 chain))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 6 (double 3 chain) chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 chain)))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) (double 3 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (double 2 (join 2 chain (double 3 chain))))))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 4 chain (double 1 (double 1 chain)))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 1 chain))))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 4 chain (double 1 chain))))))))) (join 2 chain (double 8 (join 2 chain (double 8 (double 8 chain)))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 4 (double 2 chain) (join 1 chain (double 2 (double 2 chain)))))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (double 2 chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (double 2 (double 2 chain)))))))))))))))
    (node (node
    (leaf (double 11 (join 6 (double 3 chain) (join 1 chain (join 4 chain (join 6 (double 3 chain) chain))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) chain)))))))))
    (leaf (double 11 (join 6 (double 3 chain) (join 1 chain (join 4 chain (double 3 chain))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (double 3 chain)))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 2 chain (join 4 chain (double 1 (double 1 chain))))))))) (join 2 chain (double 7 (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 6 chain (double 1 chain))))))))
    (node (node
    (leaf (double 11 (join 6 (double 3 chain) (join 1 chain (join 4 chain (join 3 chain (join 8 (double 4 chain) chain)))))) (join 2 chain (join 26 (double 7 (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 6 chain (double 1 chain)))))) chain)))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 2 chain (join 4 chain (double 2 (double 2 chain))))))))) (join 2 chain (join 26 (double 7 (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 6 chain (double 1 chain)))))) chain)))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (double 8 (join 2 chain (join 1 chain (double 7 (double 7 chain)))))))))
    (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (double 1 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (double 6 (join 2 chain (double 6 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (double 6 (double 6 (double 6 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (double 7 (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 6 chain (join 2 (double 1 chain) chain)))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 2 chain (join 4 chain (double 1 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (double 7 (double 7 (double 7 chain))))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (double 7 chain)))) (join 2 chain (double 7 (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 6 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (double 11 (join 6 (double 3 chain) (join 1 chain (join 4 chain (join 3 chain (double 4 chain)))))) (join 2 chain (join 29 (double 7 (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 6 chain (join 2 (double 1 chain) chain)))))) chain)))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) chain))) (join 2 chain (join 29 (double 7 (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 6 chain (join 2 (double 1 chain) chain)))))) (double 1 chain)))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) chain))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (double 2 (double 2 chain)))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) chain))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) chain))) (join 2 chain (join 2 chain (double 5 (join 1 chain (double 5 (double 5 chain)))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 (double 1 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) chain)))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (double 2 (double 2 chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 4 (double 4 chain)))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (double 4 (double 4 (double 4 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 12 (double 4 (double 4 chain)) chain))))))))
    (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (double 7 (join 1 chain (join 4 chain (join 2 chain (double 1 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 12 (double 4 (double 4 chain)) chain))))))))
    (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 12 (double 4 (double 4 chain)) chain))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain))))))) (join 2 chain (double 8 (join 2 chain (double 8 (join 1 chain (double 7 chain))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (double 6 (join 18 (double 6 (double 6 chain)) chain))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (double 7 (join 4 chain (double 7 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 12 (double 4 (double 4 chain)) (join 1 chain (join 2 chain (join 3 chain (double 1 chain))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (double 7 (join 4 chain (double 7 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 12 (double 4 (double 4 chain)) (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 29 (double 7 (join 4 chain (double 7 chain))) chain))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (double 6 (double 6 (double 6 (double 6 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (double 7 (join 4 chain (double 7 chain))))))) (join 2 chain (double 7 (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 7 chain))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 12 (double 4 (double 4 chain)) (join 1 chain (join 2 chain (join 3 chain (double 1 (double 1 chain)))))))))))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (double 7 (join 1 chain (join 4 chain (double 2 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 12 (double 4 (double 4 chain)) (join 1 chain (double 2 chain))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (double 1 (double 1 chain))))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 12 (double 4 (double 4 chain)) (join 1 chain (join 4 (double 2 chain) chain))))))))))
    (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 (join 3 chain (double 1 chain))))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 12 (double 4 (double 4 chain)) (join 1 chain (join 4 (double 2 chain) chain))))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (double 2 (join 2 chain (double 5 (double 5 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 12 (double 4 (double 4 chain)) (join 1 chain (join 4 (double 2 chain) chain))))))))))
    (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 (double 4 chain)))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 12 (double 4 (double 4 chain)) (join 1 chain (join 4 (double 2 chain) chain))))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 5 (double 5 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 12 (double 4 (double 4 chain)) (join 1 chain (join 4 (double 2 chain) chain))))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 3 (join 1 chain (double 3 chain))))))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 12 (double 4 (double 4 chain)) (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (double 3 chain)))))))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 (double 4 chain)))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 12 (double 4 (double 4 chain)) (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 3 chain (join 1 chain (join 2 chain (double 1 chain))))))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 3 chain))))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 12 (double 4 (double 4 chain)) (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 3 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 5 (join 10 (double 5 chain) chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 12 (double 4 (double 4 chain)) (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 3 chain (double 1 chain))))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 12 (double 4 (double 4 chain)) (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 3 chain (double 1 (double 1 chain)))))))))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (double 6 (double 6 (double 6 (double 6 chain)))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (double 1 chain)))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 2 chain (double 5 (double 5 chain))))))))))))))
    (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 12 (double 4 (double 4 chain)) (double 3 (double 3 chain))))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 2 chain))))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 12 (double 4 (double 4 chain)) (join 9 (double 3 (double 3 chain)) chain)))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (double 6 (double 6 (double 6 (double 6 chain))))))))))))
    (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 12 (double 4 (double 4 chain)) (join 9 (double 3 (double 3 chain)) chain)))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (double 6 (double 6 (double 6 (double 6 chain)))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 12 (double 4 (double 4 chain)) (join 9 (double 3 (double 3 chain)) (double 1 chain)))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 10 (double 5 chain) (double 1 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 12 (double 4 (double 4 chain)) (join 1 chain (join 4 (double 2 chain) chain))))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 5 (double 5 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 2 chain (double 5 chain)))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (join 10 (double 5 chain) chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (double 6 (double 6 (double 6 (double 6 chain))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) (double 5 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 2 chain (double 5 (join 4 chain (join 1 chain (double 2 chain)))))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain)))))) (join 2 chain (double 8 (join 2 chain (double 8 (join 1 chain (join 14 (double 7 chain) chain)))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 12 (double 4 (double 4 chain)) (join 1 chain (double 2 (double 2 chain))))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 2 (double 1 chain) chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 4 (double 4 (double 4 chain))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 8 (join 1 chain (join 2 chain (join 4 chain (double 1 chain)))))))))))))))
    (node (node (node
    (leaf (double 11 (join 6 (double 3 chain) (join 1 chain (join 4 chain (join 3 chain (join 2 chain (double 1 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) chain)))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (double 3 chain))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 3 (double 3 chain))))))))))))
    (node
    (leaf (double 11 (join 6 (double 3 chain) (join 1 chain (join 4 chain (join 3 chain (double 2 chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) chain)))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (double 1 (double 1 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 3 (double 3 chain)))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (double 1 (double 1 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 9 (double 3 (double 3 chain)) chain))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 4 (join 3 chain (double 1 chain)))))))))) (join 2 chain (double 8 (join 2 chain (double 8 (double 8 chain)))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (join 2 (double 1 chain) chain)))))) (join 2 chain (double 8 (join 2 chain (double 8 (double 8 chain)))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (join 2 (double 1 chain) chain)))))) (join 2 chain (join 2 chain (join 1 chain (double 7 (double 7 (join 14 (double 7 chain) chain))))))))
    (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (double 5 (join 13 (double 5 chain) (double 1 chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 9 (double 3 (double 3 chain)) chain))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (double 5 (join 13 (double 5 chain) chain))))) (join 2 chain (double 8 (join 2 chain (double 8 (double 8 chain)))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (join 2 (double 1 chain) chain)))))) (join 2 chain (double 8 (join 2 chain (double 8 (double 8 chain)))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (double 1 chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (double 1 chain)))))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) chain))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain)))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (double 3 chain))))) (join 2 chain (double 8 (join 2 chain (double 8 chain))))))
    (node (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 4 chain (double 1 (double 1 chain)))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 9 (double 3 (double 3 chain)) chain))))))))))
    (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (double 5 (double 5 (double 5 chain)))))) (join 2 chain (double 11 (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 4 chain)))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))) (join 2 chain (double 8 (join 2 chain (double 8 (double 8 chain)))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))) (join 2 chain (double 8 (join 2 chain (double 8 (double 8 chain)))))))
    (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (double 5 (double 5 (double 5 chain)))))) (join 2 chain (join 32 (double 11 (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 4 chain))))))) chain)))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))) (join 2 chain (double 8 (join 2 chain (double 8 (double 8 chain)))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 4 chain (double 1 chain))))))))) (join 2 chain (double 8 (join 2 chain (double 8 (double 8 chain)))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 27 (double 7 (join 4 chain (join 14 (double 7 chain) chain))) (double 1 (double 1 chain))))))) (join 2 chain (double 7 (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 6 chain (join 4 (double 2 chain) chain))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 27 (double 7 (join 4 chain (join 14 (double 7 chain) chain))) (double 1 chain)))))) (join 2 chain (double 8 (join 2 chain (double 8 (double 8 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 27 (double 7 (join 4 chain (join 14 (double 7 chain) chain))) chain))))) (join 2 chain (double 7 (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 6 chain (join 4 (double 2 chain) (double 3 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (double 7 (join 4 chain (join 14 (double 7 chain) chain))))))) (join 2 chain (double 7 (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 6 chain (join 4 (double 2 chain) chain)))))))))
    (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (double 5 (double 5 (double 5 chain)))))) (join 2 chain (join 31 (double 7 (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 6 chain (join 4 (double 2 chain) chain)))))) chain)))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 4 chain)))))))) (join 2 chain (double 8 (join 2 chain (double 8 (double 8 chain)))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (double 5 (double 5 (double 5 chain)))))) (join 2 chain (double 7 (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 6 chain (join 4 (double 2 chain) (double 3 chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 25 (double 7 (join 4 chain (double 7 chain))) chain))))) (join 2 chain (double 8 (join 2 chain (double 1 (double 8 (double 8 chain)))))))))
    (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (double 5 (double 5 (double 5 chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (double 5 (join 2 chain (join 5 chain (double 1 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 25 (double 7 (join 4 chain (double 7 chain))) chain))))) (join 2 chain (join 2 chain (join 1 chain (double 7 (double 7 (join 14 (double 7 chain) (double 2 chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (double 7 (join 4 chain (double 7 chain))))))) (join 2 chain (join 31 (double 7 (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 6 chain (join 4 (double 2 chain) chain)))))) (double 1 (double 1 chain)))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) chain))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain)))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) chain))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 1 (double 1 chain))))))))))))))))))
    (node (node
    (leaf (double 11 (join 6 (double 3 chain) (join 1 chain (join 4 chain (join 6 (double 3 chain) chain))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) chain)))))))))
    (leaf (double 11 (join 6 (double 3 chain) (join 1 chain (join 4 chain (double 3 chain))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 3 (double 3 chain))))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 chain (double 1 (double 1 chain))))))))) (join 2 chain (double 7 (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 6 chain (double 1 chain))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (double 4 (join 26 (double 4 (double 11 chain)) (double 1 chain))))) (join 2 chain (join 26 (double 7 (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 6 chain (double 1 chain)))))) chain)))
    (node
    (leaf (double 11 (double 11 (join 3 chain (join 8 (double 4 chain) chain)))) (join 2 chain (join 26 (double 7 (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 6 chain (double 1 chain)))))) chain)))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (double 8 (join 2 chain (double 8 (join 1 chain (join 14 (double 7 chain) chain)))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 chain (double 2 (double 2 chain))))))))) (join 2 chain (join 26 (double 7 (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 6 chain (double 1 chain)))))) chain)))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (double 8 (join 2 chain (join 1 chain (double 7 (double 7 chain)))))))))
    (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 (double 5 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (double 6 (join 2 chain (double 6 chain)))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 20 (double 6 (join 2 chain (double 6 chain))) chain)))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (double 1 chain)))))))))))) (join 2 chain (join 2 chain (join 1 chain (double 7 (double 7 (double 7 (double 7 chain)))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (double 3 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (double 6 (double 6 (double 6 (double 6 chain)))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (double 6 (double 6 (double 6 chain))))))))))
    (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 chain (double 1 (join 1 chain (double 4 chain)))))))))) (join 2 chain (join 26 (double 7 (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 6 chain (double 1 chain)))))) (double 4 chain))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 4 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (double 6 (double 6 (double 6 (double 6 chain)))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (double 6 (double 6 (double 6 chain))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (double 7 (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 6 chain (join 2 (double 1 chain) chain)))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 chain (double 1 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (double 7 (double 7 (double 7 chain))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) chain))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 4 (double 4 (double 4 chain)))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) chain))) (join 2 chain (double 7 (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 6 chain (join 2 (double 1 chain) chain)))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) chain))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 1 (double 1 chain)))))))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) chain))) (join 2 chain (join 2 chain (double 5 (join 1 chain (double 5 (double 5 chain))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 1 (double 1 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) chain)))))))))
    (node
    (leaf (double 11 (join 6 (double 3 chain) (join 1 chain (join 4 chain (join 3 chain (double 2 chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) chain)))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (double 4 (double 4 (double 4 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 5 (join 8 (double 4 chain) chain)))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 1 (double 1 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 chain (double 1 chain)))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 (double 1 chain) (double 4 (join 4 chain (double 1 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (double 9 (join 2 (double 1 chain) (join 8 (double 4 chain) chain))))) (join 2 chain (double 8 (join 2 chain (double 8 (double 8 chain)))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (double 8 (join 2 chain (double 8 (double 8 chain)))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 1 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 5 (join 8 (double 4 chain) chain)))))))))))
    (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (double 9 (join 2 (double 1 chain) chain)))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (double 9 (join 2 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))))
    (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 1 chain (double 5 (double 5 chain))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 5 (join 8 (double 4 chain) chain)))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (double 2 chain))))))))) (join 2 chain (double 8 (join 2 chain (double 8 (double 8 chain)))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 (double 1 chain) chain)))))) (join 2 chain (double 8 (join 2 chain (double 8 (double 8 chain))))))))
    (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (double 9 (join 2 (double 1 chain) (double 4 chain))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 4 (join 14 (double 5 chain) chain)))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 (double 1 chain) chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 5 (join 8 (double 4 chain) (join 1 chain (join 4 chain (double 1 chain)))))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (double 9 (join 2 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))))
    (node (node (node
    (leaf (double 11 (join 6 (double 3 chain) (join 1 chain (join 4 chain (join 3 chain (join 2 chain (join 6 chain (join 3 chain (double 1 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 22 (double 9 (join 2 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) chain))))) chain)))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain)))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 14 (double 5 (join 8 (double 4 chain) chain)) (double 3 (double 3 chain)))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (double 9 (join 2 (double 1 chain) chain)))) (join 2 chain (double 8 (join 2 chain (double 8 (double 8 chain)))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 (double 1 chain) chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 4 (join 4 chain (join 1 chain (double 4 (double 4 chain))))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 (double 1 chain) chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 chain (double 2 (double 2 chain)))))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 (double 1 chain) chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (double 9 (join 2 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 1 chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 chain (double 1 (double 1 chain))))))))))))))))))
    (node (node
    (leaf (double 11 (join 6 (double 3 chain) (join 1 chain (join 4 chain (join 6 (double 3 chain) chain))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 3 chain))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (double 4 (double 4 (double 4 chain))))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 7 (double 3 chain) chain))))))))))
    (leaf (double 11 (join 6 (double 3 chain) (join 1 chain (join 4 chain (double 3 chain))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 3 (join 1 chain (double 3 chain))))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) chain))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 4 (double 4 chain)))))))))))
    (node (node
    (leaf (double 11 (join 6 (double 3 chain) chain)) (join 2 chain (double 11 (join 2 chain (join 4 chain (join 1 chain (double 3 chain)))))))
    (node
    (leaf (double 11 (join 6 (double 3 chain) (join 1 chain (join 4 chain (join 3 chain (double 2 chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (double 2 chain))))))))))))
    (leaf (double 11 (join 6 (double 3 chain) chain)) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 5 (join 4 chain (join 4 (double 2 chain) chain))))))))))))
    (node
    (leaf (double 11 (join 6 (double 3 chain) (join 1 chain (join 4 chain (double 3 chain))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (double 1 (join 1 chain (double 3 chain)))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) chain))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (double 1 (join 1 chain (join 6 (double 3 chain) chain))))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) chain))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 4 (join 4 chain (double 1 chain)))))))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) (double 1 chain))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (double 1 (double 1 chain))))))))))))))
    (node (node (node
    (leaf (join 1 chain (double 5 (double 5 (double 5 chain)))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (double 3 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (double 3 chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (double 3 chain)))))) (join 2 chain (join 2 chain (double 5 (join 1 chain (double 5 chain)))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (double 3 (double 3 chain))))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 chain) chain)))))))
    (node
    (leaf (join 1 chain (double 5 (double 5 (double 5 chain)))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 chain) (double 1 chain))))))))
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) chain)) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (double 3 (double 3 (double 3 chain)))))))))))))
    (leaf (join 1 chain (double 5 (double 5 chain))) (join 2 chain (join 2 chain (double 4 (double 4 chain))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (join 4 chain (double 3 chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (double 1 (join 1 chain (double 3 chain))))))))
    (leaf chain (join 2 chain (join 2 chain (double 1 (double 4 (double 4 chain)))))))))
    (leaf chain (join 2 chain (join 2 chain (double 1 (double 4 chain))))))

/-- **Chunk 100 passes the certificate test** at its node (word length 14, masks 2251 and
14132); kernel-evaluated. -/
theorem chunk100_ok : ok 14 2251 14132 chunk100 = true := by decide +kernel

/-- The depth of chunk 100: the longest branch below the root of the chunk has 33 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk100_depth : depth chunk100 = 33 := by decide +kernel

end Erdos1183.CertChunks
