module

public import Erdos1183.CertCore

/-!
# Certificate chunk 9 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0010010101` of word length 10: the colour-`false` ranks are the mask `347` and the
colour-`true` ranks the mask `676`.  It has 362 leaves, 361 nodes and depth 34.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 9: the subtree below the word `0010010101`. -/
public def chunk9 : Cert :=
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 2 (double 2 chain))))) (join 2 chain (join 3 chain (double 2 chain))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (double 1 (double 1 chain))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain))))
    (node (node
    (leaf (double 4 (double 4 (double 4 chain))) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (double 2 (double 2 chain))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 4 (double 2 chain) (join 3 chain (double 1 chain))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain))))
    (node (node (node
    (leaf (join 1 chain (double 5 (double 5 (join 2 chain (double 5 chain))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (double 3 (join 6 (double 3 chain) chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (double 3 (double 3 chain)))))))))
    (node
    (leaf (join 1 chain (double 5 (double 5 (join 2 chain (double 5 chain))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (double 3 (double 3 chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (double 3 (double 3 chain))))))))))
    (node (node
    (leaf (join 1 chain (double 5 (double 5 (join 2 chain (double 5 chain))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 4 (double 2 chain) chain))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (double 3 (double 3 chain)))))))))
    (node
    (leaf (join 1 chain (double 5 (double 5 (join 2 chain (double 5 chain))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (double 1 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 4 (double 2 chain) chain))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (double 1 (double 1 chain)))))))))))))))
    (node (node (node
    (leaf (join 1 chain (double 7 (double 7 (join 3 chain (double 2 chain))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain))))
    (node
    (leaf (join 1 chain (double 5 (double 5 (join 2 chain (double 5 chain))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (double 3 chain)))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 8 (double 3 chain) chain)))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (double 3 (double 3 chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 8 (double 3 chain) (double 1 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 2 (double 7 chain))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 2 chain))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (double 3 (double 3 chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (double 3 chain)))))))
    (node (node
    (leaf (join 1 chain (double 5 (double 5 (join 2 chain (double 5 chain))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 4 (double 2 chain) chain))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 (double 1 chain) chain)))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 4 (double 2 chain) chain))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (double 1 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 (double 1 chain) chain)))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (double 2 (double 2 chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 (double 1 chain) chain)))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (double 1 (double 1 chain)))))))))))))
    (node
    (leaf (double 4 (double 4 (double 4 chain))) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (double 1 chain)))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (double 1 chain))))))))))
    (node (node (node
    (leaf (double 4 (double 4 (double 4 chain))) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 3 chain))))) (join 2 chain (join 3 chain (join 2 chain (double 3 (double 3 chain)))))))
    (node
    (leaf (double 4 (double 4 (double 4 chain))) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 3 (double 3 chain)))))) (join 2 chain (join 3 chain (join 2 chain (double 3 (double 3 chain))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (double 1 (double 1 chain)))))))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) chain)))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (double 1 chain))))))))) (join 2 chain (join 3 chain (double 4 (double 4 (double 4 chain)))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) chain)))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 2 (double 2 chain))))))))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) chain)))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 1 chain))))))))))) (join 2 chain (double 5 (join 3 chain (double 5 (double 5 chain))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (double 1 (double 3 chain)))))))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) (join 1 chain (double 3 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (double 3 chain))))))))) (join 2 chain (double 5 (join 3 chain (double 5 (double 5 chain)))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (double 3 chain))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (double 7 (join 1 chain (join 6 (double 3 chain) chain)))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))) (join 2 chain (double 5 (join 3 chain (double 5 (double 5 chain)))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 2 (double 2 chain))))))))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) chain)))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))) (join 2 chain (double 5 (join 3 chain (double 5 (double 5 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 2 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (double 7 (join 1 chain (join 3 chain (double 2 chain)))))))))
    (node (node
    (leaf (double 6 (join 18 (double 6 (double 6 chain)) chain)) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) chain)))))
    (leaf (double 6 (double 6 (double 6 chain))) (join 2 chain (double 5 (join 3 chain (double 5 (double 5 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (double 7 (join 1 chain (join 3 chain (join 2 chain (double 1 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))) (join 2 chain (join 3 chain (double 4 (double 4 (double 4 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))) (join 2 chain (join 3 chain (join 2 chain (double 3 (double 3 (double 3 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 3 chain (join 2 chain (double 1 (double 1 chain)))))))))))))
    (node (node
    (leaf (double 4 (double 4 (double 4 chain))) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 2 chain (double 1 (double 1 chain)))))))))) (join 2 chain (join 3 chain (join 2 chain (double 3 (double 3 chain))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (double 2 (double 2 chain))))))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) chain)))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 1 (double 1 chain)))))))))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) chain)))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 11 (double 4 chain) (double 2 chain)))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) chain)))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 1 chain))))))))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) (double 5 chain))))))))
    (node (node
    (leaf (join 1 chain (double 7 (double 7 chain))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) chain)))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 4 (join 3 chain (double 4 (double 4 chain)))))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) chain)))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) chain)))))
    (node
    (leaf (join 1 chain (double 7 (double 7 (double 7 chain)))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 1 chain (join 3 chain (join 2 chain (double 1 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 3 (double 7 chain)))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 1 chain (join 3 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 4 (join 14 (double 7 chain) chain))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) (double 4 chain))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 11 (double 4 chain) chain))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) chain)))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 11 (double 4 chain) chain))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 1 chain (double 2 chain)))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 3 (double 7 chain)))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) chain)))))
    (node
    (leaf (join 1 chain (double 7 (double 7 (join 3 chain (double 4 chain))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 1 chain (join 2 chain (double 1 chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 4 (join 3 chain (double 4 chain))))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (double 1 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 2 chain (double 1 chain))))))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (double 1 (double 1 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))) (join 2 chain (join 3 chain (join 2 chain (double 3 (double 3 (double 3 chain))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (double 2 (double 2 chain))))))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) chain)))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) chain)))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (double 2 (double 2 chain))))))))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) chain)))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 4 (join 3 chain (double 4 (double 4 chain)))))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) chain)))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (double 5 (join 3 chain (join 4 (double 2 chain) chain))))))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) (join 2 chain (join 3 chain (join 4 chain (double 1 chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 1 chain))))))))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) (join 2 chain (join 3 chain (join 4 chain (double 1 (double 1 chain))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (double 2 (join 2 chain (double 3 chain)))))))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) (join 2 chain (double 3 chain)))))))
    (node
    (leaf (double 4 (double 11 (join 8 (double 4 chain) chain))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) (join 2 chain (join 6 (double 3 chain) chain)))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 2 chain (double 3 chain))))))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) (join 2 chain (join 6 (double 3 chain) (double 1 chain)))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (double 5 (join 3 chain (double 2 chain))))))))) (join 2 chain (double 5 (join 3 chain (join 8 (double 4 chain) chain)))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (double 5 (double 5 chain)))))))) (join 2 chain (join 21 (double 5 (join 3 chain (join 8 (double 4 chain) chain))) chain)))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 2 chain (join 8 (double 3 chain) chain))))))))) (join 2 chain (double 3 (double 11 (join 5 chain (double 3 chain)))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (double 5 (double 5 chain)))))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) (join 2 chain (double 3 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 2 chain (double 3 chain))))))))) (join 2 chain (double 3 (double 11 (join 5 chain (double 3 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) chain)))))))) (join 2 chain (join 21 (double 5 (join 3 chain (join 8 (double 4 chain) chain))) (double 1 chain)))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 4 (join 3 chain (double 4 chain))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (double 4 (join 1 chain (double 4 chain)))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (double 1 chain))))))))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) (join 2 chain (join 3 chain (double 1 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (double 4 (join 1 chain (double 4 (double 4 chain)))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (double 1 (double 1 chain))))))))))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (double 1 chain)))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (double 4 (join 1 chain (join 8 (double 4 chain) chain))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 chain)))))))))))))) (join 2 chain (double 7 (double 7 chain)))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (double 3 chain))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 13 (double 4 (join 1 chain (double 4 chain))) (double 3 (double 3 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) chain)))))))) (join 2 chain (double 7 (double 7 (double 7 chain))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (double 1 (double 1 chain))))))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 3 chain (join 1 chain (double 7 (join 4 (double 2 chain) chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (double 1 chain)))))))))))))) (join 2 chain (double 5 (join 3 chain (join 8 (double 4 chain) (double 5 (double 5 chain))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (double 3 (double 3 chain)))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 3 chain (join 1 chain (double 7 (join 4 (double 2 chain) chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) chain)))))))) (join 2 chain (double 5 (join 3 chain (join 8 (double 4 chain) (double 5 (double 5 chain)))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (double 3 (double 3 chain)))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 13 (double 4 (join 1 chain (double 4 chain))) (double 3 (double 3 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) chain)))))))) (join 2 chain (double 5 (join 3 chain (join 8 (double 4 chain) (double 5 (double 5 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 13 (double 4 (join 1 chain (double 4 chain))) (double 3 (join 6 (double 3 chain) chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) chain)))))))) (join 2 chain (double 7 (double 7 (double 7 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) chain)))))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) (join 2 chain (join 3 chain (double 2 (double 2 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (double 4 (join 1 chain (double 4 (double 4 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) chain)))))))) (join 2 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) (join 2 chain (join 3 chain (double 1 (double 1 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 1 chain (join 3 chain (double 2 chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 3 chain (join 1 chain (double 2 (double 2 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))) (join 2 chain (join 3 chain (join 2 chain (double 3 (double 3 (double 3 chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))) (join 2 chain (join 3 chain (join 2 chain (double 3 (join 6 (double 3 chain) chain))))))))
    (node
    (leaf (double 4 (double 4 (double 4 chain))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 3 chain (double 1 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 3 chain (double 1 (double 1 chain))))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (double 1 (double 1 chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (double 2 (double 2 chain))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain))))
    (node (node (node
    (leaf (join 1 chain (double 5 (join 12 (double 5 chain) (double 1 chain)))) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 4 (double 2 chain) (double 3 chain)))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain))))
    (leaf (join 1 chain (double 5 (join 12 (double 5 chain) chain))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 4 chain)))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 4 (double 2 chain) chain))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 2 (double 7 chain))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 2 chain))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 4 (double 2 chain) (double 3 chain)))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain))))
    (node (node
    (leaf (join 1 chain (double 5 (double 5 (join 2 chain (double 5 chain))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 1 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 4 (double 2 chain) chain))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 2 (double 2 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 1 chain))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (double 1 chain))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (double 2 (double 2 chain))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (double 4 (double 4 (double 4 chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (join 1 chain (join 8 (double 4 chain) chain)))))))))) (join 2 chain (join 3 chain (join 2 chain (double 9 (join 2 chain (join 3 chain (join 4 chain (double 1 chain)))))))))
    (node (node (node
    (leaf (double 8 (join 6 (double 3 chain) (join 5 chain (join 3 chain (join 1 chain (join 5 chain (join 2 chain (double 1 chain)))))))) (join 2 chain (join 3 chain (join 2 chain (join 20 (double 9 (join 2 chain (join 3 chain (join 4 chain (double 1 chain))))) chain)))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 22 (double 9 (join 2 chain (join 2 (double 1 chain) chain))) (double 1 chain))))))) (join 2 chain (join 3 chain (join 2 chain (join 20 (double 9 (join 2 chain (join 3 chain (join 4 chain (double 1 chain))))) chain)))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (join 14 (double 5 (join 1 chain (double 4 chain))) (double 3 chain))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (double 3 (double 3 chain))))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (join 14 (double 5 (join 1 chain (double 4 chain))) (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))))) (join 2 chain (join 3 chain (join 2 chain (join 20 (double 9 (join 2 chain (join 3 chain (join 4 chain (double 1 chain))))) chain)))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (join 1 chain (join 8 (double 4 chain) chain)))))))))) (join 2 chain (join 3 chain (join 2 chain (join 20 (double 9 (join 2 chain (join 3 chain (join 4 chain (double 1 chain))))) (double 5 chain))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (join 14 (double 5 (join 1 chain (double 4 chain))) (double 3 (join 2 chain (double 3 chain))))))))))) (join 2 chain (join 3 chain (join 2 chain (join 20 (double 9 (join 2 chain (join 3 chain (join 4 chain (double 1 chain))))) (join 10 (double 5 chain) chain))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (join 14 (double 5 (join 1 chain (double 4 chain))) (join 2 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))) (join 2 chain (join 3 chain (join 2 chain (join 20 (double 9 (join 2 chain (join 3 chain (join 4 chain (double 1 chain))))) (join 10 (double 5 chain) (double 1 chain))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (join 14 (double 5 (join 1 chain (double 4 chain))) (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))))) (join 2 chain (join 3 chain (join 2 chain (join 20 (double 9 (join 2 chain (join 3 chain (join 4 chain (double 1 chain))))) (join 2 chain (join 3 chain (double 2 chain))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (double 8 (double 8 (join 3 chain (double 8 chain)))))) (join 2 chain (join 3 chain (join 2 chain (join 20 (double 9 (join 2 chain (join 3 chain (join 4 chain (double 1 chain))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (join 1 chain (join 8 (double 4 chain) (double 5 chain))))))))))) (join 2 chain (join 3 chain (join 2 chain (join 20 (double 9 (join 2 chain (join 3 chain (join 4 chain (double 1 chain))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (join 1 chain (join 8 (double 4 chain) (double 5 (double 5 chain)))))))))))) (join 2 chain (join 3 chain (join 2 chain (join 20 (double 9 (join 2 chain (join 3 chain (join 4 chain (double 1 chain))))) (join 2 chain (join 3 chain (join 2 chain (double 3 chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (join 14 (double 5 (join 1 chain (double 4 chain))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 6 (double 3 chain) chain)))))))))))) (join 2 chain (join 3 chain (join 2 chain (join 20 (double 9 (join 2 chain (join 3 chain (join 4 chain (double 1 chain))))) (join 2 chain (join 3 chain (join 2 chain (double 3 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (join 14 (double 5 (join 1 chain (double 4 chain))) (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 3 chain)))))))))))) (join 2 chain (double 8 (double 8 (double 8 (double 8 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (join 14 (double 5 (join 1 chain (double 4 chain))) (join 2 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))) (join 2 chain (join 3 chain (join 2 chain (join 20 (double 9 (join 2 chain (join 3 chain (join 4 chain (double 1 chain))))) (double 2 (double 5 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (join 14 (double 5 (join 1 chain (double 4 chain))) (join 2 chain (join 1 chain (double 2 chain))))))))))) (join 2 chain (join 3 chain (join 2 chain (join 20 (double 9 (join 2 chain (join 3 chain (join 4 chain (double 1 chain))))) (join 2 chain (join 3 chain (double 2 (double 2 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (double 9 (join 2 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (join 1 chain (double 3 (double 3 chain)))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (join 14 (double 5 (join 1 chain (double 4 chain))) chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (join 14 (double 5 (join 1 chain (double 4 chain))) chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (double 2 (double 2 chain)))))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 4 (join 4 chain (join 1 chain (double 4 chain))))))))))) (join 2 chain (join 3 chain (join 2 chain (join 20 (double 9 (join 2 chain (join 3 chain (join 4 chain (double 1 chain))))) chain)))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (double 9 (join 2 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (join 3 chain (join 2 chain (join 20 (double 9 (join 2 chain (join 3 chain (join 4 chain (double 1 chain))))) chain)))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (double 9 (join 2 chain (join 2 (double 1 chain) chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (join 1 chain (double 4 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 4 (join 8 (double 4 chain) (double 1 chain))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 2 chain (double 1 chain))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (double 1 (double 1 chain))))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (double 3 chain)))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 6 (double 3 chain) chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 6 (double 3 chain) (double 1 chain)))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (double 2 (double 2 chain))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node (node (node
    (leaf (join 1 chain (double 7 (double 7 (double 7 chain)))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 chain)))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 (double 3 chain))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) chain)))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (double 1 chain))))))))))))
    (node
    (leaf (join 1 chain (double 7 (double 7 (double 7 chain)))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (join 2 (double 1 chain) chain))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 4 (double 2 chain) (join 5 chain (join 2 chain (join 10 (double 5 chain) chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (join 2 (double 1 chain) chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (join 13 (double 5 chain) chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (double 4 (join 3 chain (double 1 chain)))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (join 13 (double 5 chain) chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (double 1 (double 1 chain)))))))))))))))))
    (node
    (leaf (join 1 chain (double 7 (double 7 (double 7 chain)))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (double 5 chain)))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 10 (double 5 chain) chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 10 (double 5 chain) (double 1 chain)))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (double 1 (join 1 chain (double 5 (double 5 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 (double 3 chain))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (double 4 (double 4 chain))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 chain)))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 chain))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 8 (double 4 chain) chain)))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (double 3 chain))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 3 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (join 15 (double 5 (double 5 chain)) chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 (double 4 chain)))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (join 1 chain (join 4 chain (join 1 chain (double 4 chain)))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 3 chain (double 1 chain))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 chain))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 3 chain (double 1 (double 1 chain)))))))))))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 (double 3 chain))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 9 (double 3 (double 3 chain)) (double 2 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 2 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 chain))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 (double 3 chain))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 chain)))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 chain))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (double 1 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (double 1 (double 1 chain)))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (double 2 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (double 2 chain)))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 2 chain (join 3 chain (double 1 (double 1 chain))))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (join 1 chain (double 7 (double 7 (double 7 chain)))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 6 (double 6 (double 6 chain))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node (node
    (leaf (double 3 (join 1 chain (join 2 chain (join 27 (double 8 (join 16 (double 8 chain) chain)) chain)))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 6 (join 17 (double 5 (double 6 chain)) chain)))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (double 6 (join 2 chain (join 5 chain (join 1 chain (double 5 chain)))))))))))
    (leaf (join 1 chain (double 5 (join 2 chain (join 3 chain (join 2 chain (double 6 (double 6 chain))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 4 chain))))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 4 (double 2 chain) (join 5 chain (join 2 chain (join 4 chain (join 1 chain (join 5 chain (double 1 chain))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (join 18 (double 5 (join 1 chain (double 5 chain))) chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (double 6 (join 2 chain (join 5 chain (join 1 chain (double 5 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (join 1 chain (double 5 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 2 chain)))))))))))))))
    (node
    (leaf (double 3 (join 1 chain (join 2 chain (double 8 (join 16 (double 8 chain) chain))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (join 1 chain (double 7 (double 7 (double 7 chain)))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 2 chain (double 1 chain)))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 2 chain (join 3 chain (join 2 (double 1 chain) chain)))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 2 chain (join 3 chain (double 1 chain)))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (double 6 (join 2 chain (double 6 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 6 (double 6 chain)))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (double 3 (double 3 chain)))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (double 3 chain)))))))))
    (node
    (leaf (join 1 chain (double 7 (double 7 (double 7 chain)))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 2 chain))))))))))))
    (node
    (leaf (double 3 (join 1 chain (join 2 chain (double 8 (double 8 chain))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 1 chain (double 2 (double 2 chain))))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (double 3 chain)))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (join 1 chain (double 5 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 8 (double 3 chain) (double 1 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (double 3 (double 3 (double 3 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 8 (double 3 chain) (double 1 (double 1 chain)))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 4 (double 2 chain) chain))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 1 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 1 (double 1 chain))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (double 5 (double 5 (double 5 chain)))))))
    (node (node (node
    (leaf (double 8 (join 6 (double 3 chain) (join 5 chain (join 2 chain (double 1 chain))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 1 (double 1 chain))))))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 (double 4 (double 4 chain)))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 2 (double 2 chain))))))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (join 1 chain (double 7 (double 7 (double 7 (double 7 chain))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 4 (double 4 chain))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (double 1 chain)))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 4 (double 4 chain))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (double 1 (double 1 chain))))))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 5 (join 2 chain (join 3 chain (double 1 chain)))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 5 chain)))))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 4 (double 4 chain))))))))))) (join 2 chain (join 3 chain (double 11 (join 4 (double 2 chain) chain)))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (double 5 (double 5 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 4 (double 2 chain) (join 6 chain (join 1 chain (join 4 chain (double 3 chain))))))))) (join 2 chain (join 3 chain (double 11 (join 4 (double 2 chain) (join 3 chain (join 4 chain (join 1 chain (double 3 chain)))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 4 (double 4 chain))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 4 chain)))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))) (join 2 chain (join 3 chain (join 26 (double 11 (join 4 (double 2 chain) chain)) (double 1 chain)))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))) (join 2 chain (join 3 chain (join 26 (double 11 (join 4 (double 2 chain) chain)) (double 1 (double 1 chain))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 4 (double 2 chain) (join 6 chain (join 1 chain (join 4 chain (join 3 chain (join 2 chain (double 1 chain))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 chain))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (double 5 (double 5 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 4 (double 2 chain) chain))))) (join 2 chain (double 7 (double 7 (join 14 (double 7 chain) chain)))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 4 (double 2 chain) (join 6 chain (join 1 chain (join 4 chain (join 3 chain (double 2 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (double 2 chain)))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 chain))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 chain))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (double 2 (double 2 chain)))))))))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 4 (double 2 chain) (join 6 chain (join 1 chain (join 4 chain (join 6 (double 3 chain) chain))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 4 (double 2 chain) (join 6 chain (join 1 chain (join 4 chain (double 3 chain))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (double 3 chain)))))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (join 2 chain (double 1 chain))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (double 2 (double 2 chain)))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 chain)))))))))))) (join 2 chain (join 3 chain (double 11 (join 4 (double 2 chain) (join 3 chain (join 4 chain (double 1 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (double 3 chain)))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (double 5 chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (double 2 (double 5 chain)))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 (join 2 chain (double 3 chain))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 10 (double 5 chain) chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 10 (double 5 chain) (double 1 chain)))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 2 chain)))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (double 1 (double 1 chain)))))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain)))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 4 (double 2 chain) (join 6 chain (join 1 chain (join 4 chain (join 3 chain (double 2 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (double 1 chain))))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (double 5 chain)))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 3 chain)))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 3 (double 3 chain))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (double 8 (join 1 chain (join 2 chain (join 5 chain (join 6 (double 3 chain) chain)))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 3 (double 3 chain))))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 3 (double 3 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (double 8 (join 1 chain (join 2 chain (join 5 chain (join 6 (double 3 chain) (double 2 chain)))))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain)))))))))))
    (node
    (leaf (double 11 (double 11 (join 8 (double 4 chain) chain))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 3 (double 3 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 3 (join 6 (double 3 chain) chain)))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 3 chain (double 1 chain))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 3 chain (double 1 (double 1 chain)))))))))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 4 (double 2 chain) (join 6 chain (join 1 chain (join 4 chain (join 3 chain (double 2 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (join 17 (double 5 (double 5 chain)) chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (double 5 (double 5 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 chain))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (double 2 (double 5 chain)))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 3 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 6 (double 3 chain) chain)))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 3 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 3 chain)))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 2 (join 2 chain (double 3 chain))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (double 2 (double 5 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (double 2 chain))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 2 (double 2 chain)))))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (double 1 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (double 3 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) chain))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (join 6 (double 3 chain) chain)))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 4 (double 2 chain) (double 7 chain)))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 (double 3 chain)) chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 3 chain (double 1 (double 1 chain))))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 3 chain (double 1 chain)))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 4 (double 4 (double 4 chain))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 4 (join 8 (double 4 chain) chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 4 (double 4 (double 4 chain)))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (double 3 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 4 (double 4 (double 4 chain))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (join 6 (double 3 chain) chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 4 (double 4 (double 4 chain))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 4 (double 2 chain) chain))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 1 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 1 (double 1 chain))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (double 5 (double 5 (double 5 chain))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 1 (double 1 chain))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (double 4 (double 4 (double 4 chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 2 (double 2 chain))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 1 (double 1 chain)))))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 7 (join 4 chain (join 3 chain (double 1 chain))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (double 7 chain))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (join 1 chain (double 7 (double 7 (double 7 (double 7 chain))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 4 (double 2 chain) (double 7 (join 7 chain (double 4 chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 4 (join 4 chain (join 3 chain (double 4 (double 4 chain)))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 4 chain (double 1 chain))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 4 chain (double 1 (double 1 chain)))))))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 1 chain (double 3 (join 6 (double 3 chain) chain)))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 chain (double 3 (double 3 chain))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 1 chain (double 3 (double 3 chain)))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 chain (double 3 (double 3 chain)))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 4 (double 7 chain))))))))) (join 2 chain (join 3 chain (double 11 (join 4 (double 2 chain) chain)))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (double 1 chain)))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 (double 1 chain) chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (double 1 (double 1 chain))))))))))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 9 (double 9 (join 2 chain (join 7 chain (double 1 chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 chain (double 3 chain))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 chain (join 8 (double 3 chain) chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 1 chain (double 3 (double 3 chain)))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 chain (join 8 (double 3 chain) (double 1 chain))))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 7 (join 4 chain (join 3 chain (double 2 chain))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 2 chain))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 (double 1 chain) chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 chain))))))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 1 chain (double 3 (double 3 chain)))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 chain (double 3 chain))))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 chain)))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 4 (double 2 chain) (double 7 chain)))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 chain))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 (double 1 chain) chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 (double 1 chain) chain)))))))))) (join 2 chain (join 3 chain (double 11 (join 4 (double 2 chain) (join 1 chain (join 6 chain (double 1 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 1 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 8 (double 4 chain) chain))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (double 4 (double 4 (double 4 chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (join 1 chain (double 3 chain))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (double 4 (double 4 (double 4 chain)))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 7 (double 3 chain) chain)))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (join 1 chain (double 3 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 4 (double 4 (double 4 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 4 (double 4 chain))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (double 1 (double 1 chain)))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 chain)))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 2 (double 2 chain))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) chain)))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (join 10 (double 5 chain) (double 1 chain)))))))))) (join 2 chain (join 3 chain (double 11 (join 4 (double 2 chain) chain)))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))))))))))) (join 2 chain (join 3 chain (double 11 (join 4 (double 2 chain) chain)))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))) (join 2 chain (join 3 chain (join 26 (double 11 (join 4 (double 2 chain) chain)) chain))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))) (join 2 chain (join 3 chain (double 11 (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))) (join 2 chain (join 3 chain (double 11 (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 4 chain))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 7 (join 4 chain (join 3 chain (join 2 chain (double 1 chain)))))))))))) (join 2 chain (join 3 chain (join 23 (double 11 (join 4 (double 2 chain) chain)) chain))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))) (join 2 chain (join 3 chain (join 23 (double 11 (join 4 (double 2 chain) chain)) chain))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))))))))) (join 2 chain (join 3 chain (join 23 (double 11 (join 4 (double 2 chain) chain)) chain))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))) (join 2 chain (double 7 (double 7 (join 14 (double 7 chain) chain))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 7 (join 4 chain (join 3 chain (double 2 chain))))))))))) (join 2 chain (join 3 chain (join 23 (double 11 (join 4 (double 2 chain) chain)) (double 2 chain)))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))) (join 2 chain (join 3 chain (join 23 (double 11 (join 4 (double 2 chain) chain)) (join 4 (double 2 chain) chain)))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))) (join 2 chain (join 3 chain (join 23 (double 11 (join 4 (double 2 chain) chain)) (double 2 (double 2 chain)))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 7 (join 4 chain (join 6 (double 3 chain) chain)))))))))) (join 2 chain (join 3 chain (join 23 (double 11 (join 4 (double 2 chain) chain)) chain))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (double 3 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))))))))))) (join 2 chain (join 3 chain (double 11 (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))) (join 2 chain (join 3 chain (double 11 (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 4 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (double 1 chain))))))))))) (join 2 chain (join 3 chain (double 11 (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (double 1 chain))))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 chain)))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 2 (double 2 chain))))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 4 chain (double 5 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 2 chain)))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (double 2 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain)))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) chain)))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (join 10 (double 5 chain) chain))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (double 1 chain))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 4 (double 2 chain) (join 14 (double 7 chain) chain)))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 4 (double 2 chain) (join 14 (double 7 chain) chain)))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (double 2 (double 2 chain))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 28 (double 7 (join 4 (double 2 chain) (join 14 (double 7 chain) chain))) chain)))) (join 2 chain (join 3 chain (double 11 (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 7 (join 4 (double 2 chain) (join 14 (double 7 chain) chain)))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 4 chain (double 2 (double 5 chain)))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 4 chain)))))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (double 4 (join 3 chain (double 1 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 chain))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (double 1 (double 1 chain)))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain)))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 2 chain)))))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (double 2 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 5 (join 4 chain (join 4 (double 2 chain) chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (double 1 (join 1 chain (double 3 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 4 (join 4 chain (double 1 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (double 1 chain))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (double 1 (double 1 chain)))))))))))))
    (node
    (leaf (join 1 chain (double 5 (double 5 chain))) (join 2 chain (join 3 chain (join 2 chain (double 3 chain)))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 3 (double 3 chain)))))) (join 2 chain (join 3 chain (join 2 chain (join 8 (double 3 chain) chain)))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))) (join 2 chain (double 5 (double 5 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))) (join 2 chain (double 5 (join 3 chain (double 2 chain))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 6 (double 3 chain) (double 1 chain)))))) (join 2 chain (join 3 chain (join 2 chain (double 3 chain)))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 6 (double 3 chain) chain))))) (join 2 chain (join 3 chain (join 2 chain (double 3 chain))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 3 chain))))) (join 2 chain (join 3 chain (double 2 (join 2 chain (double 3 chain)))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (join 4 chain (double 1 chain))))))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 1 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))) (join 2 chain (double 5 (join 3 chain (join 4 (double 2 chain) chain))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (double 2 (double 2 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (double 2 chain)))) (join 2 chain (join 3 chain (double 2 (double 2 chain)))))))

/-- **Chunk 9 passes the certificate test** at its node (word length 10, masks 347 and
676); kernel-evaluated. -/
theorem chunk9_ok : ok 10 347 676 chunk9 = true := by decide +kernel

/-- The depth of chunk 9: the longest branch below the root of the chunk has 34 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk9_depth : depth chunk9 = 34 := by decide +kernel

end Erdos1183.CertChunks
