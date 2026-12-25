module

public import Erdos1183.CertCore

/-!
# Certificate chunk 465 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`011000101100` of word length 12: the colour-`false` ranks are the mask `3257` and the
colour-`true` ranks the mask `838`.  It has 329 leaves, 328 nodes and depth 27.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 465: the subtree below the word `011000101100`. -/
public def chunk465 : Cert :=
    (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 1 (double 1 chain)))))) chain)
    (node (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 4 (join 3 chain (double 1 chain)))))) chain)
    (leaf (join 14 (double 7 (join 3 chain (join 2 (double 1 chain) chain))) chain) (join 1 chain (double 7 chain))))
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) chain))) (join 1 chain (double 7 chain))))
    (node (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (double 5 (join 2 chain (join 3 chain (double 1 chain)))))) chain)
    (node (node (leaf (double 4 (join 3 chain (double 4 (double 4 chain)))) chain) (node (node
    (leaf (double 5 (double 5 (join 10 (double 5 chain) chain))) chain)
    (leaf (double 5 (double 5 (double 5 chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 4 (double 4 chain)))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))) chain)
    (node (node (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (double 1 (double 1 chain))))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 2 chain (double 1 chain)))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (double 1 chain)))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))))
    (node
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 4 (join 8 (double 4 chain) chain))))))))
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))))))
    (node (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (double 1 chain))))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (double 2 (double 2 chain)))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (double 2 (double 2 (double 2 chain)))))))))))))
    (node
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) chain))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (double 2 (double 2 (double 2 chain)))))))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (join 2 chain (double 1 (double 1 chain))))))))))))))))
    (node
    (leaf (double 4 (join 3 chain (double 4 (double 4 chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 4 chain)))))))
    (node
    (leaf (double 5 (double 5 (double 5 chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (double 1 chain))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 3 chain (double 1 (double 1 chain)))))))))))))))
    (node (node (node (leaf (double 4 (join 3 chain (double 4 (double 4 chain)))) chain) (node (node
    (node (leaf (double 5 (double 5 (double 5 chain))) chain)
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 3 chain)))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (double 3 (double 3 chain))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (double 5 (double 5 chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 5 chain)))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))) chain)
    (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (double 5 (join 12 (double 5 chain) chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (double 1 chain)))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (double 5 (double 5 chain)))) (join 1 chain (double 7 chain))))
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 2 chain (join 3 chain (double 1 (double 1 chain))))))))))))))))
    (node
    (leaf (double 4 (join 3 chain (double 4 (double 4 chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 2 chain)))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (double 5 (double 5 chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 2 (double 2 chain)))))))))))))
    (node (node (leaf (double 4 (join 3 chain (double 4 (double 4 chain)))) chain) (node
    (leaf (double 5 (double 5 (double 5 chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (double 3 chain))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 3 chain)))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (double 1 (double 3 chain)))))))))))
    (node
    (leaf (double 4 (join 3 chain (double 4 (double 4 chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 2 chain (double 1 chain))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))
    (node (node (node
    (leaf (join 3 chain (double 1 (join 1 chain (double 6 chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (double 1 chain))))))))
    (node (node (node
    (leaf (join 19 (double 7 (join 3 chain (join 2 (double 1 chain) chain))) (double 1 chain)) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 19 (double 7 (join 3 chain (join 2 (double 1 chain) chain))) chain) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (double 3 chain))))))))))
    (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (double 5 (join 2 chain (double 5 chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (double 2 (double 2 chain))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (double 2 chain))))))))))
    (node (node (node
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) (double 7 chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 4 (double 2 chain) chain))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))))) (join 1 chain (join 1 chain (double 6 (double 6 (double 6 chain)))))))
    (node
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) (double 7 chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 4 (double 2 chain) chain))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))))) (join 1 chain (join 1 chain (double 6 (double 6 (double 6 chain))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (double 2 chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (double 2 (double 2 chain))))))))))))))
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) chain))) (join 1 chain (join 1 chain (double 6 (double 6 chain)))))))
    (node (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (double 5 (join 2 chain (double 5 chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 4 (double 4 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 4 chain)))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (double 3 chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (double 3 chain)))))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 4 (join 4 chain (join 1 chain (double 3 chain))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 6 (double 3 chain) chain)))))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 4 (double 4 (double 4 chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 1 chain))))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (double 3 chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 1 (double 1 chain)))))))))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 9 (double 4 chain) chain)))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 5 (double 5 chain))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 4 chain)))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (double 1 (join 1 chain (double 4 chain))))))))))))
    (node (node
    (leaf (join 3 chain (double 1 (join 1 chain (double 6 (double 6 chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 4 (double 4 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 5 (double 5 chain)))))))
    (leaf (join 3 chain (join 1 chain (double 6 (double 6 chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 1 (double 5 (double 5 chain))))))))))
    (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 4 (double 4 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (double 3 chain)))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (double 3 chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (double 3 chain))))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 4 (double 4 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (double 1 chain))))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 1 (double 5 chain))))))))))
    (node (node (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 (double 1 chain))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 4 (double 4 chain)))))))))
    (node (node (node (node
    (leaf (join 19 (double 7 (join 3 chain (join 2 (double 1 chain) chain))) (join 2 chain (double 1 (double 1 chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (join 19 (double 7 (join 3 chain (join 2 (double 1 chain) chain))) (double 2 (double 2 chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node (node (node (node
    (leaf (join 19 (double 7 (join 3 chain (join 2 (double 1 chain) chain))) (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 1 (double 1 chain)))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) (join 6 chain (join 1 chain (join 4 chain (join 3 chain (double 2 chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 5 (join 2 chain (join 3 chain (double 1 chain)))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 5 chain)))))))))))))
    (node (node
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) (join 6 chain (join 1 chain (join 4 chain (join 6 (double 3 chain) chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) (join 6 chain (join 1 chain (join 4 chain (double 3 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (double 5 (double 5 chain)))))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 4 (double 4 chain))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 4 chain)))))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (double 5 (join 2 chain (join 4 chain (double 5 (double 5 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (join 3 chain (double 1 chain))))))))))))))
    (leaf (join 19 (double 7 (join 3 chain (join 2 (double 1 chain) chain))) (join 2 chain (join 2 (double 1 chain) chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (join 3 chain (double 1 (double 1 chain)))))))))))))))))))
    (node (node (node
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) (join 6 chain (join 1 chain (join 4 chain (join 3 chain (join 2 chain (double 1 chain))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (double 5 (double 5 chain)))))))))))
    (node
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) (join 6 chain (join 1 chain (join 4 chain (join 3 chain (double 2 chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (double 2 chain)))))))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (double 5 (join 2 chain (join 4 chain (double 5 chain)))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (double 5 (join 2 chain (join 4 chain (double 5 chain)))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (double 2 (double 2 chain)))))))))))))))))
    (node
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) (join 6 chain (join 1 chain (join 4 chain (double 3 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (double 5 (join 2 chain (join 4 chain (double 5 (double 5 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (join 2 chain (double 1 chain))))))))))))))
    (leaf (join 19 (double 7 (join 3 chain (join 2 (double 1 chain) chain))) (join 2 chain (join 2 (double 1 chain) chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (double 2 (double 2 chain)))))))))))))))
    (leaf (join 19 (double 7 (join 3 chain (join 2 (double 1 chain) chain))) (join 2 chain (join 2 (double 1 chain) chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))))))
    (leaf (join 19 (double 7 (join 3 chain (join 2 (double 1 chain) chain))) (join 2 chain (double 1 chain))) (join 1 chain (join 1 chain (double 6 (double 6 (double 6 chain)))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 (double 3 chain)))))))))))
    (node (node (node
    (leaf (join 19 (double 7 (join 3 chain (join 2 (double 1 chain) chain))) (double 2 (double 2 chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 19 (double 7 (join 3 chain (join 2 (double 1 chain) chain))) (join 4 (double 2 chain) chain)) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (double 5 chain))))))))))
    (leaf (join 19 (double 7 (join 3 chain (join 2 (double 1 chain) chain))) (double 2 chain)) (join 1 chain (double 7 (join 1 chain (join 4 chain (join 2 chain (join 5 chain (double 2 chain)))))))))
    (node (node (node
    (leaf (double 7 (join 3 chain (double 1 (join 1 chain (double 7 chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 (double 3 chain))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 (join 6 (double 3 chain) chain)))))))))))
    (leaf (join 19 (double 7 (join 3 chain (join 2 (double 1 chain) chain))) chain) (join 1 chain (double 7 (join 1 chain (join 4 chain (join 2 chain (join 5 chain (double 2 chain)))))))))))
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) chain))) (join 1 chain (join 1 chain (double 6 (double 6 chain)))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (double 2 (double 2 chain))))))))))
    (node (node (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 1 (double 1 chain))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 4 (join 4 chain (join 3 chain (double 1 chain))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 5 (join 1 chain (double 4 chain))))))))
    (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 1 (join 1 chain (double 3 chain)))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 14 (double 5 (join 1 chain (double 4 chain))) chain))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 4 (double 4 (double 4 chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 14 (double 5 (join 1 chain (double 4 chain))) chain))))))
    (node (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (double 5 (join 2 chain (join 4 chain (double 5 chain)))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 14 (double 5 (join 1 chain (double 4 chain))) chain))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 1 chain (join 9 (double 3 chain) chain))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 14 (double 5 (join 1 chain (double 4 chain))) (double 3 (double 3 chain)))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 1 chain (double 3 chain))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 14 (double 5 (join 1 chain (double 4 chain))) (double 3 chain))))))))
    (node
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) (double 7 chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 14 (double 5 (join 1 chain (double 4 chain))) (join 3 chain (join 2 chain (double 1 chain)))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 1 chain (double 3 chain))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 14 (double 5 (join 1 chain (double 4 chain))) (join 3 chain (join 2 chain (double 1 (double 1 chain))))))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 (double 1 chain) chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 4 (join 4 chain (join 1 chain (double 4 chain))))))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 2 (double 2 chain))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 14 (double 5 (join 1 chain (double 4 chain))) chain))))))
    (node (node (node
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) (join 7 chain (join 4 chain (join 3 chain (double 1 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 14 (double 5 (join 1 chain (double 4 chain))) chain))))))
    (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 1 chain (double 3 (join 6 (double 3 chain) chain)))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 14 (double 5 (join 1 chain (double 4 chain))) chain))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (double 5 (join 2 chain (join 4 chain (double 5 (double 5 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 14 (double 5 (join 1 chain (double 4 chain))) chain))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 1 chain (double 3 (double 3 chain)))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 14 (double 5 (join 1 chain (double 4 chain))) (double 3 (double 3 chain))))))))))
    (node
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) (join 7 chain (double 4 chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 14 (double 5 (join 1 chain (double 4 chain))) chain))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (double 5 (join 2 chain (join 4 chain (double 5 (double 5 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 14 (double 5 (join 1 chain (double 4 chain))) (join 2 chain (join 1 chain (join 3 chain (double 1 chain))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 (double 1 chain) chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 14 (double 5 (join 1 chain (double 4 chain))) (join 2 chain (join 1 chain (join 3 chain (double 1 (double 1 chain)))))))))))))))
    (node (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 9 (join 3 chain (join 2 (double 1 chain) (join 7 chain (double 1 chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 14 (double 5 (join 1 chain (double 4 chain))) chain))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 1 chain (double 3 (double 3 chain)))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 14 (double 5 (join 1 chain (double 4 chain))) (double 3 chain))))))))
    (node
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) (join 7 chain (join 4 chain (join 3 chain (double 2 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 14 (double 5 (join 1 chain (double 4 chain))) (join 2 chain (join 1 chain (double 2 chain)))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (double 5 (join 2 chain (join 4 chain (double 5 (double 5 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 14 (double 5 (join 1 chain (double 4 chain))) (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 (double 1 chain) chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 14 (double 5 (join 1 chain (double 4 chain))) (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 1 chain (double 3 (double 3 chain)))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 14 (double 5 (join 1 chain (double 4 chain))) (double 3 chain)))))))
    (node
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) (double 7 chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 14 (double 5 (join 1 chain (double 4 chain))) (join 2 chain (join 1 chain (join 2 chain (double 1 chain))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 (double 1 chain) chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 14 (double 5 (join 1 chain (double 4 chain))) (join 2 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 (double 1 chain) chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 14 (double 5 (join 1 chain (double 4 chain))) (join 2 chain (double 1 chain)))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 1 chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 5 (join 1 chain (join 8 (double 4 chain) chain))))))))))
    (node (node (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 chain)))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 1 chain (join 2 chain (double 1 chain)))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 (join 1 chain (double 3 chain))))))))))))
    (node (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 1 chain (double 2 (double 2 chain)))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 7 (double 3 chain) chain)))))))))
    (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 (double 3 chain))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 7 (double 3 chain) chain)))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 3 (join 6 (double 3 chain) chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 5 (double 5 (double 5 chain)))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 (double 3 chain))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 7 (double 3 chain) chain)))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 5 (double 5 (double 5 chain)))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 4 (double 4 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 (join 1 chain (double 3 chain)))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 4 (double 4 chain))))))))))
    (node (node (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (double 1 (double 1 chain)))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 chain)))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 2 (double 2 chain))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) chain)))))))))
    (node (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (double 5 (join 2 chain (join 4 chain (join 10 (double 5 chain) (double 1 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) chain)))))))))
    (node (node (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (double 5 (join 2 chain (join 4 chain (double 5 (join 10 (double 5 chain) chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) chain)))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (double 5 (join 2 chain (join 4 chain (double 5 (double 5 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (double 4 (double 4 chain))))))))))))
    (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 3 chain))))))))))))
    (node
    (leaf (join 30 (double 7 (join 3 chain (join 2 (double 1 chain) (join 7 chain (join 4 chain (join 6 (double 3 chain) chain)))))) (double 2 chain)) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 6 (double 3 chain) chain))))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 3 (double 3 chain)))))))))))))))
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) (join 7 chain (join 4 chain (join 6 (double 3 chain) chain)))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (double 4 (double 4 chain)))))))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (double 5 (join 2 chain (join 4 chain (double 5 (double 5 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 5 (join 1 chain (join 4 chain (join 2 chain (double 5 chain))))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 22 (double 5 (join 1 chain (join 4 chain (join 2 chain (double 5 chain))))) chain))))))
    (node
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) (double 7 (double 7 chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 22 (double 5 (join 1 chain (join 4 chain (join 2 chain (double 5 chain))))) (double 1 chain)))))))
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) (join 7 chain (join 4 chain (double 3 chain)))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 22 (double 5 (join 1 chain (join 4 chain (join 2 chain (double 5 chain))))) (double 1 (double 1 chain))))))))))))
    (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (double 5 (join 2 chain (join 4 chain (double 5 (double 5 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (double 4 chain))))))))))
    (node (node
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) (double 7 chain)))) (join 1 chain (join 1 chain (double 11 (join 4 chain (join 3 chain (join 9 (double 4 chain) chain)))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 11 (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 2 chain))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 9 (double 4 chain) (double 2 chain)))))))))))
    (node (node (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 14 (double 3 (join 3 chain (double 4 chain))) (join 2 chain (join 3 chain (double 1 (double 1 chain))))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 3 (double 3 chain)))))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 14 (double 3 (join 3 chain (double 4 chain))) (join 2 chain (join 3 chain (double 1 chain)))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (double 4 (double 5 chain))))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 14 (double 3 (join 3 chain (double 4 chain))) chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain)))))))))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 11 (join 1 chain (double 5 (double 5 chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 3 (join 6 (double 3 chain) chain)))))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 14 (double 3 (join 3 chain (double 4 chain))) chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 14 (double 3 (join 3 chain (double 4 chain))) chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 9 (double 4 chain) (double 2 (double 2 chain)))))))))))))))
    (node
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) (double 7 chain)))) (join 1 chain (join 1 chain (join 29 (double 11 (join 4 chain (join 3 chain (join 9 (double 4 chain) chain)))) chain))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 3 (join 3 chain (double 4 chain))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (double 4 (double 4 chain))))))))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (double 5 (join 2 chain (join 4 chain (double 5 (double 5 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 3 chain (double 1 chain)))))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 3 chain (double 1 (double 1 chain))))))))))))))))))
    (node (node (node
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) (join 7 chain (join 4 chain (join 3 chain (join 2 chain (double 1 chain)))))))) (join 1 chain (double 7 chain)))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (double 5 (join 2 chain (join 4 chain (double 5 (double 5 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 5 (join 1 chain (join 4 chain (join 2 chain (double 5 chain))))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 22 (double 5 (join 1 chain (join 4 chain (join 2 chain (double 5 chain))))) chain))))))
    (node
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) (double 7 (double 7 chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 22 (double 5 (join 1 chain (join 4 chain (join 2 chain (double 5 chain))))) (double 1 chain)))))))
    (leaf (join 3 chain (join 1 chain (double 6 (join 18 (double 6 (double 6 chain)) chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 22 (double 5 (join 1 chain (join 4 chain (join 2 chain (double 5 chain))))) (double 1 (double 1 chain))))))))))))
    (node
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) (join 7 chain (join 4 chain (join 3 chain (double 2 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 2 chain))))))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (double 5 (join 2 chain (join 4 chain (double 5 (double 5 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))))
    (node
    (leaf (join 3 chain (join 1 chain (double 6 (join 18 (double 6 (double 6 chain)) chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 2 (double 2 chain)))))))))))))
    (leaf (join 3 chain (join 1 chain (double 6 (double 6 (double 6 chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) (double 1 (double 1 chain))))))))))))))))))
    (node
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) (join 7 chain (join 4 chain (double 3 chain)))))) (join 1 chain (join 26 (double 7 chain) chain)))
    (node
    (leaf (double 7 (join 3 chain (join 2 (double 1 chain) (double 7 chain)))) (join 1 chain (join 26 (double 7 chain) (double 1 chain))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))))) (join 1 chain (join 26 (double 7 chain) (double 1 (double 1 chain)))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (double 1 chain))))))))) (join 1 chain (join 1 chain (double 6 (double 6 (double 6 chain)))))))))
    (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 chain)))))))))
    (node (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 2 (double 2 chain))))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) chain)))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 5 (join 1 chain (join 4 chain (double 5 chain))))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 2 (double 2 chain))))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (double 2 chain))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 2 chain)))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 5 (join 1 chain (join 4 chain (double 5 chain)))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain)))))))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) chain)))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (double 5 (join 2 chain (join 4 chain (double 5 chain)))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (double 1 chain))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain)))))))))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 2 chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 5 (join 1 chain (join 4 chain (double 2 chain)))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 5 (join 1 chain (join 4 chain (join 4 (double 2 chain) chain)))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (double 1 (join 1 chain (double 3 chain))))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 4 (join 4 chain (double 1 chain))))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 1 chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (double 1 (double 1 chain)))))))))))))
    (node (node (node (node
    (leaf (join 3 chain (join 1 chain (double 3 (double 3 (double 3 chain))))) chain) (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (double 2 (double 2 chain))))))) chain)
    (node (node (leaf (double 4 (join 3 chain (double 4 chain))) chain) (node (node (node
    (leaf (double 4 (double 7 (join 3 chain (double 4 chain)))) chain) (node
    (leaf (double 5 (double 5 (join 10 (double 5 chain) chain))) (join 1 chain (join 1 chain (double 10 (join 4 chain (double 3 chain))))))
    (node
    (leaf (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 2 (double 1 chain) (double 3 (double 3 chain)))))) (join 1 chain (join 1 chain (join 20 (double 10 (join 4 chain (double 3 chain))) chain))))
    (leaf (join 20 (double 5 (double 5 (double 5 chain))) chain) (join 1 chain (join 1 chain (join 20 (double 10 (join 4 chain (double 3 chain))) (double 1 chain))))))))
    (leaf (double 5 (double 5 (double 5 chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 4 chain (join 1 chain (double 2 chain)))))))))))
    (node
    (leaf (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 2 (double 1 chain) (double 3 chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 4 (double 4 chain)))))))
    (leaf (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 2 (double 1 chain) chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 4 (join 8 (double 4 chain) chain))))))))))
    (node
    (leaf (double 4 (join 3 chain (double 4 (double 4 chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 4 chain (double 1 chain)))))))))
    (leaf (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (double 1 chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 4 chain (double 1 (double 1 chain))))))))))))))
    (leaf (join 3 chain (join 1 chain (double 3 (join 6 (double 3 chain) chain)))) (join 1 chain (join 1 chain (join 4 chain (double 3 (double 3 chain)))))))
    (node (node (leaf (join 3 chain (join 1 chain (double 3 (double 3 (double 3 chain))))) chain)
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (double 2 (double 2 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (double 2 chain))))))))
    (node (node
    (leaf (double 4 (join 3 chain (double 4 (double 4 chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) chain))))))))
    (node
    (leaf (double 5 (double 5 (double 5 chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) chain))))))))
    (node
    (leaf (join 3 chain (double 8 (join 4 (double 2 chain) (double 3 chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 3 chain)))))))))
    (node (node (node (node
    (leaf (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 2 chain (join 3 chain (join 4 chain (double 1 (double 1 chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 1 chain)))))))))))
    (leaf (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 2 chain (join 3 chain (join 4 chain (double 1 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 5 (join 3 chain (join 4 (double 2 chain) chain))))))))))
    (leaf (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 4 (double 4 (double 4 chain)))))))))
    (leaf (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (double 2 (double 2 chain))))))))))))
    (leaf (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))))))))
    (leaf (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (double 2 (double 2 chain))))))))))))
    (leaf (join 3 chain (join 1 chain (double 3 (double 3 chain)))) (join 1 chain (join 1 chain (join 4 chain (double 3 (double 3 chain))))))))
    (node (node (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 3 chain (double 1 (double 1 chain)))))))) chain)
    (node (node
    (leaf (double 4 (join 3 chain (double 4 chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 4 chain))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 3 chain (double 2 (double 2 chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 9 (double 4 chain) chain))))))
    (node (node
    (leaf (double 4 (double 7 (join 3 chain (double 4 chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 9 (double 4 chain) chain))))))
    (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 3 (join 8 (double 4 chain) (double 3 chain)))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 9 (double 4 chain) chain))))))
    (node
    (leaf (double 7 (join 11 (double 4 chain) (join 3 chain (double 2 chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 9 (double 4 chain) (join 2 chain (join 1 chain (double 2 chain)))))))))
    (node (node (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 10 (double 5 chain) (double 1 (double 1 chain)))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 9 (double 4 chain) (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))
    (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 5 (join 1 chain (double 5 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 9 (double 4 chain) (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (double 2 (join 10 (double 5 chain) (double 2 chain)))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 9 (double 4 chain) (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))
    (node
    (leaf (double 7 (join 11 (double 4 chain) (double 5 (double 5 chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 9 (double 4 chain) (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))
    (node (node
    (leaf (double 7 (double 7 (double 7 (double 7 chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 9 (double 4 chain) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (double 1 chain)))))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 10 (double 5 chain) (join 2 (double 1 chain) chain))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 9 (double 4 chain) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (double 2 (double 2 chain))))))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 10 (double 5 chain) (join 2 (double 1 chain) chain))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 9 (double 4 chain) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (double 1 (double 1 chain))))))))))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 10 (double 5 chain) (double 1 chain))))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 9 (double 4 chain) (double 5 chain)))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 10 (double 5 chain) chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 9 (double 4 chain) (double 3 (join 2 chain (double 3 chain))))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 5 (join 1 chain (double 5 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 9 (double 4 chain) (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 14 (double 3 (join 8 (double 4 chain) chain)) (join 2 chain (double 3 chain)))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 9 (double 4 chain) (double 3 chain)))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (double 5 chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 9 (double 4 chain) (double 2 (double 5 chain)))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 14 (double 3 (join 8 (double 4 chain) chain)) chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 9 (double 4 chain) (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 3 (join 8 (double 4 chain) (double 3 chain)))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 9 (double 4 chain) (double 3 chain)))))))
    (node (node
    (leaf (double 11 (join 3 chain (join 2 (double 1 chain) chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 9 (double 4 chain) (join 2 chain (join 1 chain (join 2 chain (double 1 chain))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 14 (double 3 (join 8 (double 4 chain) chain)) chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 9 (double 4 chain) (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 3 (join 8 (double 4 chain) chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 9 (double 4 chain) (join 2 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))
    (leaf (double 4 (join 3 chain (double 4 chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 9 (double 4 chain) (join 2 chain (double 1 chain)))))))))))
    (node
    (leaf (double 4 (join 3 chain (double 4 (double 4 chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 9 (double 4 chain) chain))))))
    (node
    (leaf (double 5 (double 5 (double 5 chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 9 (double 4 chain) (double 1 chain)))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 3 chain (double 1 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 9 (double 4 chain) (double 1 (double 1 chain))))))))))))
    (node (node (node
    (leaf (double 4 (join 3 chain (double 4 chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 4 chain))))))
    (leaf (double 3 (join 14 (double 7 chain) chain)) (join 1 chain (double 7 (join 1 chain (join 4 chain (double 3 chain)))))))
    (node
    (leaf (double 4 (join 3 chain (double 4 (double 4 chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 8 (double 4 chain) chain))))))
    (node
    (leaf (double 5 (double 5 (double 5 chain))) (join 1 chain (double 7 (join 1 chain (join 4 chain (double 3 chain))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 8 (double 4 chain) chain)))) (join 1 chain (double 7 (join 1 chain (join 4 chain (join 6 (double 3 chain) chain)))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 4 chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 1 (double 4 chain)))))))))
    (node (node
    (leaf (double 3 (double 7 chain)) (join 1 chain (join 1 chain (join 4 chain (double 3 (double 3 chain))))))
    (node (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 3 chain (double 2 (double 2 chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain)))))
    (node (node (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))) (join 1 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain)))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (double 2 (double 2 chain)))))))))) (join 1 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain)))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 4 (join 3 chain (double 4 (double 4 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain)))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 1 chain)))))))))) (join 1 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (join 2 chain (join 3 chain (join 4 chain (double 1 chain))))))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 3 chain (double 2 (join 2 chain (double 3 chain))))))))) (join 1 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (join 2 chain (double 3 chain)))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 3 chain (join 2 chain (double 3 chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (join 2 chain (join 6 (double 3 chain) chain)))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 3 chain (join 2 chain (double 3 chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (join 2 chain (join 6 (double 3 chain) (double 1 chain)))))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (double 5 (join 3 chain (double 2 chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain)))))
    (node (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (double 5 (double 5 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain)))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 3 chain (join 2 chain (join 8 (double 3 chain) chain)))))))) (join 1 chain (double 11 (join 1 chain (join 4 chain (double 3 (double 3 chain))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (double 5 (double 5 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (join 2 chain (double 3 chain)))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 3 chain (join 2 chain (double 3 chain)))))))) (join 1 chain (double 11 (join 1 chain (join 4 chain (double 3 (double 3 chain)))))))))
    (node
    (leaf (double 4 (double 7 chain)) (join 1 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (join 2 chain (join 3 chain (join 2 chain (double 1 chain)))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (join 2 chain (join 3 chain (join 2 chain (double 1 (double 1 chain))))))))))))))
    (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 4 (join 3 chain (join 8 (double 4 chain) chain)))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 4 (join 1 chain (double 4 chain))))))))
    (node (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 4 (join 3 chain (double 4 (double 4 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 13 (double 4 (join 1 chain (double 4 chain))) chain))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 3 chain (join 2 chain (double 3 (double 3 chain))))))))) (join 1 chain (double 11 (join 1 chain (join 4 chain (double 3 (double 3 chain))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 15 (double 4 (join 3 chain (double 4 chain))) chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 4 (join 1 chain (double 4 (double 4 chain))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 4 (join 3 chain (double 4 chain)))))) (join 1 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (join 2 chain (double 3 chain)))))))))
    (node (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (double 1 chain)))))))))) (join 1 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (join 2 chain (join 3 chain (double 1 chain))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 4 (join 1 chain (double 4 (double 4 chain))))))))))
    (node
    (leaf (double 7 (join 11 (double 4 chain) chain)) (join 1 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 4 (join 1 chain (double 4 (double 4 chain)))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (join 2 chain (join 3 chain (double 1 (double 1 chain)))))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 3 chain (double 2 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (double 2 (double 2 chain)))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) chain)) (join 1 chain (join 1 chain (join 4 chain (double 3 (double 3 (double 3 chain)))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) chain)) (join 1 chain (join 1 chain (join 4 chain (double 3 (join 6 (double 3 chain) chain))))))))
    (node (node (node
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) (double 1 chain)) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (double 1 chain))))))))
    (node (node
    (leaf (double 4 (join 3 chain (double 4 (double 4 chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (double 5 (double 5 (double 5 chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) chain))))))))
    (node (node (node (node
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) (join 1 chain (join 2 chain (join 3 chain (double 1 (double 1 chain)))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) chain))))))))
    (node (node (node (node
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (double 1 (double 1 chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) (join 1 chain (join 2 chain (double 4 (join 3 chain (double 1 chain)))))) (join 1 chain (double 11 (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 4 chain)))))))))
    (node (node (node
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) (join 1 chain (join 2 chain (join 3 chain (double 1 (join 1 chain (join 6 (double 3 chain) chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) (join 1 chain (join 2 chain (join 3 chain (double 1 (join 1 chain (double 3 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 3 chain))))))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 5 (join 1 chain (double 5 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 5 (join 1 chain (double 5 (double 5 chain))))))))))
    (node (node
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) (join 1 chain (join 2 chain (double 4 (double 4 chain))))) (join 1 chain (double 11 (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 4 chain))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 5 (join 1 chain (double 5 (double 5 chain)))))))) (join 1 chain (double 11 (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 8 (double 4 chain) chain))))))))
    (node
    (leaf (join 3 chain (join 1 chain (join 18 (double 6 (join 1 chain (join 10 (double 5 chain) chain))) (double 3 (join 1 chain (double 3 chain)))))) (join 1 chain (double 11 (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 8 (double 4 chain) chain))))))))
    (node
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) (join 1 chain (join 2 chain (double 4 (double 4 chain))))) (join 1 chain (join 29 (double 11 (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 8 (double 4 chain) chain)))))) (double 1 chain))))
    (leaf (join 3 chain (join 1 chain (join 18 (double 6 (join 1 chain (join 10 (double 5 chain) chain))) (double 3 chain)))) (join 1 chain (join 29 (double 11 (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 8 (double 4 chain) chain)))))) (double 1 (double 1 chain)))))))))
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 5 (join 1 chain (double 5 (double 5 chain))))))))))))
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 1 chain (double 6 (double 6 (double 6 chain)))))))
    (node (node
    (leaf (double 5 (double 11 (join 10 (double 5 chain) chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 5 chain))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 5 (join 1 chain (double 5 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 17 (double 5 chain) chain))))))
    (node (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 5 (join 1 chain (double 5 (double 5 chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 17 (double 5 chain) chain))))))
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 6 (double 3 chain) chain)))))) (join 1 chain (double 11 (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 chain)))))))))))
    (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 5 (join 1 chain (double 5 (double 5 chain)))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 3 chain)))))))))))))
    (node
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 1 (double 3 chain))))))))))))))
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 3 chain)))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 1 (join 6 (double 3 chain) chain)))))))))))))))))
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 5 (join 1 chain (double 5 (double 5 chain))))))))))))
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) (join 1 chain (join 2 chain (join 3 chain (double 1 chain))))) (join 1 chain (join 1 chain (double 6 (join 4 chain (join 2 chain (double 6 chain))))))))))
    (leaf (join 3 chain (join 1 chain (double 6 (join 1 chain (join 10 (double 5 chain) chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (double 3 (double 3 chain)))))))))))
    (node (node
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) (double 3 (double 3 chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (double 3 chain)))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 5 chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 5 (join 1 chain (double 5 chain)))))))))
    (node
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) (double 3 (double 3 chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (double 3 chain)))))))))
    (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 5 (join 1 chain (double 5 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 8 (double 3 chain) (double 1 chain))))))))))
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) chain) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (double 3 (double 3 (double 3 chain))))))))))))
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) chain) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 8 (double 3 chain) (double 1 (double 1 chain)))))))))))))))
    (node (node (node (node
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) (join 1 chain (join 2 chain (join 4 chain (double 1 (double 1 chain)))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 1 chain)))))))))))
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) (join 1 chain (join 2 chain (join 4 chain (double 1 chain))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 4 (join 1 chain (double 4 (double 4 chain))))))))))
    (node (node (node (node
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 14 (double 7 chain) (double 1 (double 1 chain)))))))) (join 1 chain (double 7 (join 1 chain (join 4 chain (join 6 chain (join 2 (double 1 chain) chain)))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 14 (double 7 chain) (double 1 chain))))))) (join 1 chain (double 7 (join 1 chain (join 4 chain (join 6 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (join 14 (double 7 chain) chain)))))) (join 1 chain (double 7 (join 1 chain (join 4 chain (join 6 chain (join 2 (double 1 chain) (double 3 chain)))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 1 chain (double 7 chain)))))) (join 1 chain (double 7 (join 1 chain (join 4 chain (join 6 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) chain) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 4 (join 1 chain (double 4 (double 4 chain)))))))))))
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) chain) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (double 2 (double 2 chain))))))))))))
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) chain) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 1 (double 1 chain))))))))))))))))
    (node
    (leaf (double 4 (join 3 chain (double 4 (double 4 chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) chain) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 1 (double 5 chain))))))))))
    (node (node (node
    (leaf (double 4 (join 3 chain (double 4 (double 4 chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (double 5 (double 5 (double 5 chain))) (join 1 chain (double 7 (join 1 chain (join 4 chain (double 3 chain))))))
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) chain) (join 1 chain (double 7 (join 1 chain (join 4 chain (join 6 (double 3 chain) chain))))))))
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) chain) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (double 2 (double 2 chain))))))))))
    (node (node
    (leaf (double 4 (join 3 chain (double 4 (double 4 chain)))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (double 5 (double 5 (double 5 chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (double 3 chain)))))))))
    (leaf (join 15 (double 4 (join 3 chain (double 4 chain))) chain) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (double 1 (join 1 chain (double 3 chain))))))))))))
    (leaf (double 4 (join 3 chain (double 4 chain))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (double 1 (double 4 chain))))))))))
    (leaf (join 3 chain (join 2 (double 1 chain) chain)) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (double 1 (double 1 chain)))))))))))))

/-- **Chunk 465 passes the certificate test** at its node (word length 12, masks 3257 and
838); kernel-evaluated. -/
theorem chunk465_ok : ok 12 3257 838 chunk465 = true := by decide +kernel

/-- The depth of chunk 465: the longest branch below the root of the chunk has 27 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk465_depth : depth chunk465 = 27 := by decide +kernel

end Erdos1183.CertChunks
