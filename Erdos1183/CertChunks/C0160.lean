module

public import Erdos1183.CertCore

/-!
# Certificate chunk 160 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00110010111000100` of word length 17: the colour-`false` ranks are the mask `112819` and the
colour-`true` ranks the mask `18252`.  It has 210 leaves, 209 nodes and depth 23.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 160: the subtree below the word `00110010111000100`. -/
public def chunk160 : Cert :=
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 4 (join 4 chain (double 1 chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (double 1 (join 1 chain (join 6 (double 3 chain) chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (double 1 (join 1 chain (double 3 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain)))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 1 (double 1 chain))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (double 2 (double 2 (double 2 chain))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (join 4 (double 2 chain) (join 1 chain (join 4 chain (double 1 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 chain))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (double 5 (double 5 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 15 (double 5 (double 5 chain)) chain)))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 3 chain (join 1 chain (join 2 chain (double 1 chain))))))))))))) (join 2 chain (double 7 (join 1 chain (double 7 (double 7 chain)))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (double 3 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (double 3 chain)))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain))))))))))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (double 4 (join 2 chain (double 4 chain))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (double 4 chain))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (join 4 (double 2 chain) (double 5 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 9 (double 4 chain) chain))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 3 chain (join 1 chain (double 3 chain)))))))))))) (join 2 chain (double 7 (join 1 chain (double 7 (double 7 chain))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (double 4 (double 4 chain))))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (double 7 (join 1 chain (join 6 chain (join 4 (double 2 chain) (join 3 chain (join 2 chain (double 1 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 15 (double 5 (double 5 chain)) chain)))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 3 chain (double 2 chain))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (double 2 chain))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 6 (double 3 chain) (double 1 chain))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 15 (double 5 (double 5 chain)) chain)))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 6 (double 3 chain) chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 4 chain (double 3 chain))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (double 3 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain))))))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (double 9 (double 9 (join 3 chain (join 4 chain (double 1 chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (double 1 chain)))))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) (join 3 chain (join 4 chain (join 1 chain (join 2 chain (double 1 chain)))))))))))))) (join 2 chain (double 7 (join 1 chain (double 7 (double 7 chain))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))))) (join 2 chain (double 7 (join 1 chain (join 21 (double 7 (double 7 chain)) chain))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))))) (join 2 chain (double 7 (join 1 chain (double 7 (join 14 (double 7 chain) chain)))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (double 4 (double 4 chain)))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (double 2 (double 2 chain))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (double 1 (double 1 chain))))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 4 chain (double 1 chain))))))))))))))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (join 4 (double 2 chain) chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 5 chain)))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (join 4 (double 2 chain) chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 3 chain (double 1 chain)))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (join 4 (double 2 chain) chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 3 chain (double 1 (double 1 chain))))))))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 2 chain)))))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 16 (double 5 (join 4 chain (join 4 (double 2 chain) chain))) (double 1 chain)))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 4 (double 2 chain) chain)))))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 4 (join 4 chain (join 1 chain (double 4 (double 4 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 4 (double 2 chain) chain)))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 3 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (double 3 (double 3 chain))))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 4 (join 4 chain (join 1 chain (double 4 (double 4 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 4 (double 2 chain) chain)))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 3 (double 3 chain))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (double 3 (double 3 chain)))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 16 (double 5 (join 4 chain (join 4 (double 2 chain) chain))) (join 1 chain (join 2 chain (join 4 chain (double 1 (double 1 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) chain))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 16 (double 5 (join 4 chain (join 4 (double 2 chain) chain))) (join 1 chain (join 2 chain (join 4 chain (double 1 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 4 (double 4 (double 4 chain))))))))))))
    (node (node
    (leaf (double 11 (join 1 chain (join 3 chain (double 8 chain)))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) chain))))))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 16 (double 5 (join 4 chain (join 4 (double 2 chain) chain))) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 2 (double 2 chain))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) chain))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 16 (double 5 (join 4 chain (join 4 (double 2 chain) chain))) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 5 (join 3 chain (double 5 (double 5 chain))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 16 (double 5 (join 4 chain (join 4 (double 2 chain) chain))) (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 2 chain)))))))))) (join 2 chain (double 15 (join 12 (double 4 (double 4 chain)) (join 3 chain (double 2 chain)))))))
    (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 31 (double 6 (join 2 chain (join 5 chain (double 6 (double 6 chain))))) (double 1 (double 1 chain)))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) chain))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 31 (double 6 (join 2 chain (join 5 chain (double 6 (double 6 chain))))) (double 1 chain))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 4 (double 2 chain) (double 7 chain)))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (double 6 (join 2 chain (join 5 chain (join 18 (double 6 (double 6 chain)) chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 10 (join 2 chain (double 3 (double 3 chain)))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (double 6 (join 2 chain (join 5 chain (double 6 (double 6 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 5 (join 3 chain (double 5 (double 5 chain))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 16 (double 5 (join 4 chain (join 4 (double 2 chain) chain))) chain))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 4 (double 2 chain) (double 7 (join 1 chain (join 3 chain (join 2 chain (double 1 chain)))))))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 16 (double 5 (join 4 chain (join 4 (double 2 chain) chain))) chain))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 4 (double 4 (double 4 chain)))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 16 (double 5 (join 4 chain (join 4 (double 2 chain) chain))) chain))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (double 3 (double 3 (double 3 chain)))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 16 (double 5 (join 4 chain (join 4 (double 2 chain) chain))) chain))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 3 chain (join 2 chain (double 1 (double 1 chain))))))))))))))))))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 4 (join 4 chain (join 1 chain (double 4 (double 4 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 4 (double 2 chain) chain)))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 16 (double 5 (join 4 chain (join 4 (double 2 chain) chain))) (join 1 chain (join 3 chain (join 2 chain (double 1 (double 1 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (double 3 (double 3 chain)))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 16 (double 5 (join 4 chain (join 4 (double 2 chain) chain))) (join 1 chain (join 3 chain (double 2 (double 2 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) chain))))))))))
    (node
    (leaf (double 11 (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 5 chain (join 1 chain (join 3 chain (join 4 (double 2 chain) chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) chain))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 16 (double 5 (join 4 chain (join 4 (double 2 chain) chain))) (join 1 chain (join 3 chain (join 2 chain (double 1 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (double 1 chain)))))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 16 (double 5 (join 4 chain (join 4 (double 2 chain) chain))) chain))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (double 3 (double 3 (double 3 chain)))))))))))))
    (node
    (leaf (double 11 (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 5 chain (join 1 chain (join 3 chain (double 2 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 9 (double 3 (double 3 chain)) chain))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 16 (double 5 (join 4 chain (join 4 (double 2 chain) chain))) chain))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (double 3 (double 3 (double 3 chain))))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 16 (double 5 (join 4 chain (join 4 (double 2 chain) chain))) chain))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (double 3 (join 6 (double 3 chain) chain)))))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 4 (join 4 chain (join 1 chain (double 4 (double 4 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 3 chain (double 1 chain))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 16 (double 5 (join 4 chain (join 4 (double 2 chain) chain))) chain))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 3 chain (double 1 (double 1 chain)))))))))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (join 4 (double 2 chain) chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 4 (double 2 chain) chain)))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 6 (double 3 chain) (double 1 (double 1 chain)))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (double 3 chain))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 6 (double 3 chain) (double 1 chain))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 3 (double 3 chain))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (double 3 chain))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 6 (double 3 chain) chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 3 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 2 (join 2 chain (double 3 chain))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (join 4 (double 2 chain) chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 1 chain)))))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (double 2 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 2 (double 2 chain)))))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (double 1 (double 1 chain))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 chain))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (double 2 (double 2 (double 2 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 4 chain)))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (double 4 (join 3 chain (double 1 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (double 2 (join 10 (double 5 chain) chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 15 (double 5 (double 5 chain)) chain)))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (double 1 (join 1 chain (double 3 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 10 (join 1 chain (join 4 chain (double 3 chain)))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (double 2 (double 5 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain))))))))))
    (node (node (node (node
    (leaf (double 11 (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (double 3 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 15 (double 5 (double 5 chain)) chain)))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 12 (double 4 (double 4 chain)) chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 chain)))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (double 4 (double 4 chain))))))))) (join 2 chain (double 7 (join 1 chain (double 7 (double 7 chain)))))))
    (node (node
    (leaf (double 11 (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (double 3 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 10 (join 1 chain (join 4 chain (double 3 chain))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (double 8 (join 2 chain (join 6 (double 3 chain) (double 2 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 chain))))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (join 15 (double 5 chain) chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (double 3 (double 3 chain)))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (double 5 chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 3 chain (join 1 chain (double 2 (double 2 chain))))))))))))))
    (node
    (leaf (double 11 (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (double 3 chain))))))))) (join 2 chain (double 7 (join 1 chain (double 7 (double 7 chain))))))
    (node
    (leaf (double 11 (double 11 (join 1 chain (join 6 (double 3 chain) chain)))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 21 (double 10 (join 1 chain (join 4 chain (double 3 chain)))) (double 1 chain))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 1 chain (double 3 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 21 (double 10 (join 1 chain (join 4 chain (double 3 chain)))) (double 1 (double 1 chain)))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) chain)))))))) (join 2 chain (double 6 (double 6 (double 6 chain))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (join 10 (double 5 chain) (double 1 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (join 10 (double 5 chain) chain))))))))
    (node
    (leaf (double 11 (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 9 (double 4 chain) chain)))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 16 (double 5 (join 10 (double 5 chain) chain)) chain)))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (join 10 (double 5 chain) chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (double 2 (double 5 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 16 (double 5 (join 10 (double 5 chain) chain)) chain)))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (double 8 (join 2 chain (join 6 (double 3 chain) (double 1 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 16 (double 5 (join 10 (double 5 chain) chain)) chain)))))))
    (node
    (leaf (double 11 (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (double 3 chain))))))))) (join 2 chain (double 7 (join 1 chain (double 7 (double 7 chain))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 6 (double 3 chain) chain))))))))) (join 2 chain (double 7 (join 1 chain (join 21 (double 7 (double 7 chain)) chain)))))))
    (node (node
    (leaf (double 11 (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (double 3 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (double 3 chain))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (double 5 chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 16 (double 5 (join 10 (double 5 chain) chain)) (join 2 chain (join 1 chain (double 2 chain)))))))))))
    (node
    (leaf (double 11 (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (double 3 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (double 1 (double 3 chain)))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (double 3 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (double 1 (join 6 (double 3 chain) chain))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (double 1 chain)))))))) (join 2 chain (double 6 (double 6 (double 6 chain))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 chain))))))))))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain))))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (double 2 (double 2 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 2 chain)))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (double 2 (double 5 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 chain))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 4 (double 2 chain) (join 1 chain (join 3 chain (double 1 (double 1 chain)))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 18 (double 5 (double 5 chain)) chain)))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 4 (double 2 chain) (join 1 chain (join 3 chain (double 1 chain))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 chain)))))))))
    (node
    (leaf (double 11 (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 5 chain (double 3 (double 3 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 18 (double 5 (double 5 chain)) chain)))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 4 (double 2 chain) (double 4 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 chain))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 4 (double 2 chain) chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (join 18 (double 5 chain) chain)))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (double 5 chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 18 (double 5 (double 5 chain)) chain)))))))
    (node
    (leaf (double 11 (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 5 chain (double 3 (double 3 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 18 (double 5 (double 5 chain)) chain)))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (double 4 (double 4 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 18 (double 5 (double 5 chain)) (join 1 chain (join 2 chain (double 1 chain))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 4 (double 2 chain) chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 18 (double 5 (double 5 chain)) (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 4 (double 2 chain) chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 chain)))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (double 2 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (double 5 chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 4 chain (double 1 (double 1 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (double 1 chain)))))))))
    (node (node
    (leaf (join 1 chain (double 14 (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) chain))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (join 2 (double 1 chain) chain)))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 4 chain (double 2 (double 2 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (join 2 (double 1 chain) chain)))))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (double 7 (join 21 (double 7 (double 7 chain)) (double 1 chain))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (join 2 (double 1 chain) chain)))))))))
    (leaf (join 1 chain (join 31 (double 14 (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) chain)))) chain)) (join 2 chain (join 1 chain (double 14 (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain))))))))))
    (node (node
    (leaf (join 1 chain (double 14 (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 3 (double 3 chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (join 2 (double 1 chain) chain)))))))))
    (leaf (join 1 chain (join 31 (double 14 (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) chain)))) chain)) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (double 2 chain))))))))))))))
    (leaf (join 1 chain (double 14 (join 6 (double 3 chain) (join 4 chain (join 2 (double 1 chain) chain))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (double 3 chain)))))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (double 4 (double 4 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 chain))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 4 chain (join 2 (double 1 chain) chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 4 chain (double 1 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (join 2 (double 1 chain) chain)))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 4 chain (join 1 chain (double 2 (double 2 chain))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (join 2 (double 1 chain) chain)))))))))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (double 4 (double 4 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 chain))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))) (join 2 chain (double 7 (join 1 chain (double 7 (join 14 (double 7 chain) chain)))))))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (double 5 (join 8 (double 4 chain) chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 23 (double 5 (double 5 chain)) chain)))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 4 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (double 4 (double 4 (double 4 chain)))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 4 chain (join 1 chain (join 2 chain (double 1 chain))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (join 2 (double 1 chain) (join 3 chain (join 4 chain (double 1 (double 1 chain)))))))))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (double 5 (double 5 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (join 2 (double 1 chain) (double 3 chain))))))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 4 chain (join 7 (double 3 chain) (double 1 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (join 2 (double 1 chain) (join 6 (double 3 chain) chain))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 4 chain (join 7 (double 3 chain) chain))))))))) (join 2 chain (double 7 (join 1 chain (double 7 (join 14 (double 7 chain) chain)))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 4 chain (double 3 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 10 (join 1 chain (join 4 chain (double 3 (double 3 chain))))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (double 4 (double 4 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (join 2 (double 1 chain) (join 6 (double 3 chain) (double 1 chain)))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (join 2 (double 1 chain) (join 6 (double 3 chain) (double 1 (double 1 chain))))))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 chain)))))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (double 5 (double 5 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (join 13 (double 5 chain) chain))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (double 4 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (double 4 (double 4 chain))))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (double 5 (double 5 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 19 (double 5 (join 13 (double 5 chain) chain)) chain)))))))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (double 4 (double 4 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (double 4 (double 4 chain)))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 4 chain (join 1 chain (double 3 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 10 (join 1 chain (join 4 chain (double 3 (double 3 chain))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (double 1 (double 4 (double 4 chain)))))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (join 13 (double 5 chain) (double 1 chain))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 (double 3 chain)))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 8 (double 3 chain) (double 1 (double 1 chain))))))))))))))
    (node (node (node
    (leaf (double 11 (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (double 1 chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (double 1 chain))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))
    (node
    (leaf (double 4 (join 23 (double 11 chain) chain)) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))
    (leaf (double 4 (double 11 chain)) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (double 1 (join 6 (double 3 chain) chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (double 1 (double 3 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain)))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (double 3 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain))))))))))
    (node
    (leaf (double 11 (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 7 (join 4 chain (join 6 (double 3 chain) chain)))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (double 4 (double 4 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 6 (double 3 chain) (double 1 (double 1 chain)))))))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 2 (double 2 chain))))))))))) (join 2 chain (double 6 (double 6 (double 6 chain)))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 2 (double 2 chain))))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 7 (join 4 chain (join 3 chain (double 2 chain))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 2 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 2 chain (join 3 chain (double 1 (double 1 chain))))))))))))) (join 2 chain (double 6 (join 18 (double 6 (double 6 chain)) chain))))
    (node
    (leaf (join 1 chain (join 3 chain (double 7 (join 1 chain (join 6 chain (double 7 chain)))))) (join 2 chain (join 25 (double 6 (join 18 (double 6 (double 6 chain)) chain)) chain)))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (join 1 chain (join 2 chain (join 3 chain (double 1 chain)))))))))))) (join 2 chain (double 6 (double 6 (double 6 (double 6 chain))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (double 3 (double 3 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))))))))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (double 5 (double 5 (double 5 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 9 (double 3 (double 3 chain)) chain)))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (double 7 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 (double 3 chain))))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) chain))))))) (join 2 chain (double 6 (double 6 (double 6 (double 6 chain)))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (double 5 (join 10 (double 5 chain) chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (double 3 (double 3 chain)))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 20 (double 5 (double 5 (double 5 chain))) chain)))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (join 10 (double 5 chain) chain))))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (double 7 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 7 (join 4 chain (join 3 chain (join 2 chain (double 1 chain)))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) chain))))))) (join 2 chain (join 24 (double 6 (double 6 (double 6 chain))) (double 1 (double 1 chain)))))))))
    (node (node
    (leaf (double 4 (double 11 chain)) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))
    (node (node (node (node
    (leaf (join 26 (double 4 (double 11 chain)) (join 2 chain (double 1 (double 1 chain)))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain))))))))))
    (node
    (leaf (join 26 (double 4 (double 11 chain)) (double 2 (double 2 chain))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 7 (join 4 chain (join 6 (double 3 chain) chain)))))))))
    (leaf (join 29 (double 11 (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 chain)))))))) chain) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 7 (join 4 chain (join 6 (double 3 chain) chain)))))))))))
    (leaf (double 11 (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain)))))))))))))
    (leaf (join 26 (double 4 (double 11 chain)) chain) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain))))))))))
    (node
    (leaf (double 11 (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))))))))))
    (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (double 4 (double 4 chain))))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))
    (leaf (double 4 (double 11 chain)) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (join 10 (double 5 chain) chain)))))))))))))
    (node (node (node
    (leaf (join 27 (double 4 (double 11 chain)) (double 1 chain)) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (join 10 (double 5 chain) (double 1 chain)))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (double 5 chain)))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (join 10 (double 5 chain) (join 2 (double 1 chain) chain))))))))))
    (node
    (leaf (double 11 chain) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 17 (double 5 (join 10 (double 5 chain) (double 1 chain))) chain)))))))
    (node (node (node (node
    (leaf (join 27 (double 4 (double 11 chain)) (join 3 chain (double 1 (double 1 chain)))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 17 (double 5 (join 10 (double 5 chain) (double 1 chain))) chain)))))))
    (leaf (join 27 (double 4 (double 11 chain)) (join 3 chain (double 1 chain))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 4 (double 4 chain)))))))))))
    (leaf (join 27 (double 4 (double 11 chain)) chain) (join 2 chain (double 6 (double 6 (double 6 (double 6 chain)))))))
    (leaf (join 27 (double 4 (double 11 chain)) chain) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (join 10 (double 5 chain) chain))))))))))
    (leaf (double 4 (double 11 chain)) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 1 chain (double 5 (double 5 (join 10 (double 5 chain) chain))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 1 (double 1 chain)))))))))))))))))
    (node (node (node
    (leaf (double 11 (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (double 2 chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 2 (double 2 chain))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 (double 3 chain)))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 2 (double 2 (double 2 chain))))))))))))
    (node (node
    (leaf (double 4 (double 11 chain)) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 6 (double 2 (double 2 chain)) chain)))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 (double 3 chain)))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 2 (double 2 (double 2 chain))))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 3 chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain)))))) (join 2 chain (double 4 (double 4 (double 4 chain)))))))

/-- **Chunk 160 passes the certificate test** at its node (word length 17, masks 112819 and
18252); kernel-evaluated. -/
theorem chunk160_ok : ok 17 112819 18252 chunk160 = true := by decide +kernel

/-- The depth of chunk 160: the longest branch below the root of the chunk has 23 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk160_depth : depth chunk160 = 23 := by decide +kernel

end Erdos1183.CertChunks
