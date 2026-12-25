module

public import Erdos1183.CertCore

/-!
# Certificate chunk 25 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0010011100010010110` of word length 19: the colour-`false` ranks are the mask `309019` and the
colour-`true` ranks the mask `215268`.  It has 137 leaves, 136 nodes and depth 27.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 25: the subtree below the word `0010011100010010110`. -/
public def chunk25 : Cert :=
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain)))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (double 5 (double 5 (double 5 chain))))) (join 2 chain (join 3 chain (join 1 chain (double 5 (double 5 chain))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (double 4 (join 3 chain (double 1 chain))))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 4 chain))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (double 5 (double 5 (double 5 chain))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) chain)))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (double 5 (double 5 (double 5 (double 5 chain)))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) chain)))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (double 4 (double 4 chain)))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 4 chain))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (double 5 (double 5 (double 5 (double 5 chain)))))) (join 2 chain (join 3 chain (join 1 chain (double 10 (join 1 chain (join 4 chain (double 3 chain))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 1 chain (double 3 (join 1 chain (double 3 chain)))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (double 3 chain))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (double 4 (double 4 chain)))))))) (join 2 chain (join 3 chain (join 1 chain (join 21 (double 10 (join 1 chain (join 4 chain (double 3 chain)))) (double 1 chain))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 1 chain (double 3 chain)))))))) (join 2 chain (join 3 chain (join 1 chain (join 21 (double 10 (join 1 chain (join 4 chain (double 3 chain)))) (double 1 (double 1 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 1 chain (double 5 (double 5 (double 5 chain))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (double 2 (double 2 chain)))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) chain)))))
    (node (node
    (leaf (join 1 chain (double 7 (join 2 chain (join 15 (double 5 (double 5 chain)) chain)))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) chain)))))
    (leaf (join 1 chain (double 7 (join 2 chain (double 5 (double 5 chain))))) (join 2 chain (join 3 chain (join 1 chain (double 5 (double 5 (double 5 chain))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 1 (double 1 chain))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (double 1 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 1 chain)))))))))) (join 2 chain (join 3 chain (double 6 (double 6 (double 6 chain)))))))
    (node (node (node (node
    (leaf (join 1 chain (join 28 (double 7 (join 2 chain (join 5 chain (double 7 chain)))) (double 1 (double 1 chain)))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) chain)))))))
    (leaf (join 1 chain (join 28 (double 7 (join 2 chain (join 5 chain (double 7 chain)))) (double 1 chain))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 7 (join 2 chain (join 1 chain (double 4 chain)))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 1 (double 3 chain))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) (double 3 chain))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (double 4 (join 3 chain (double 4 (double 4 chain)))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) (join 6 (double 3 chain) chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 3 chain)))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain)))))))))))
    (node
    (leaf (join 1 chain (double 7 (join 2 chain (join 5 chain (double 7 chain))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) (join 6 (double 3 chain) chain))))))))
    (leaf (join 1 chain (join 28 (double 7 (join 2 chain (join 5 chain (double 7 chain)))) chain)) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) (join 6 (double 3 chain) (double 1 chain))))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (double 2 (double 2 chain)))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) chain)))))))
    (node (node (node
    (leaf (join 1 chain (double 7 (double 7 (double 7 chain)))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) chain)))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 3 (double 3 chain))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 chain))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 3 (double 3 (double 3 chain)))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) chain))))))))))
    (leaf (join 1 chain (join 28 (double 7 (join 2 chain (join 5 chain (double 7 chain)))) (double 3 chain))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 6 (double 3 chain) (double 1 chain))))))))))))))
    (leaf (join 1 chain (double 7 (join 2 chain (join 5 chain (double 7 chain))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 7 (double 7 chain)))))))
    (node (node
    (leaf (join 1 chain (double 7 (double 7 (double 7 (double 7 chain))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) chain)))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 3 (double 3 (double 3 chain)))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) chain)))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (double 2 chain))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 2 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain)))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 (double 3 chain)))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 3 (double 3 (double 3 chain)))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 chain))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 12 (double 4 (double 4 chain)) (double 1 (double 1 chain))))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 1 chain)))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 12 (double 4 (double 4 chain)) (double 1 chain)))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (double 5 (double 5 (double 5 chain)))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 12 (double 4 (double 4 chain)) chain))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (double 5 (double 5 (double 5 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 12 (double 4 (double 4 chain)) chain))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 4 (double 4 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (double 4 (double 4 chain)))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (double 2 (double 2 chain))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (join 4 chain (double 3 (double 3 chain))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))))))))))
    (node
    (leaf (join 1 chain (double 7 (double 7 (double 7 (double 7 chain))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (double 1 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (double 1 (double 1 chain))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (double 2 chain))))))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 7 (join 2 chain (join 1 chain (join 4 chain (double 2 chain))))))))))))
    (leaf (join 1 chain (double 7 (join 2 chain (join 5 chain (double 7 chain))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 7 (double 7 chain))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 15 (double 4 (join 3 chain (double 4 chain))) (double 1 (double 1 chain))))))))) (join 2 chain (join 3 chain (double 6 (double 6 (double 6 chain))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 15 (double 4 (join 3 chain (double 4 chain))) (double 1 chain)))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (double 4 (join 3 chain (join 8 (double 4 chain) chain))))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 chain)))))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (double 4 (join 3 chain (double 4 (double 4 chain)))))))))) (join 2 chain (join 3 chain (double 6 (join 18 (double 6 (double 6 chain)) chain)))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 15 (double 4 (join 3 chain (double 4 chain))) chain))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (join 15 (double 4 (join 3 chain (double 4 chain))) chain))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 2 chain (join 4 chain (join 1 chain (double 3 chain))))))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 6 (double 3 chain) (double 4 (join 3 chain (double 4 chain))))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (double 6 (join 18 (double 6 (double 6 chain)) chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (double 2 (double 2 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 chain (double 1 (double 1 chain))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (double 5 (join 1 chain (join 4 chain (double 5 chain)))))) (join 2 chain (join 3 chain (join 1 chain (double 5 (join 10 (double 5 chain) chain))))))
    (node (node
    (leaf (join 1 chain (double 7 (join 2 chain (double 5 (double 5 chain))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (double 1 chain))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 (double 1 chain))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) chain))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 chain)))))))))) (join 2 chain (join 3 chain (double 6 (double 6 (double 6 chain)))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) chain))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) chain))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 1 (double 1 chain))))))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) chain))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 (double 4 (double 4 chain)))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) chain))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (double 5 (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 2 chain (join 4 chain (double 5 chain)))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) chain))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 2 (double 2 chain))))))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (join 4 chain (double 2 chain)))))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (double 6 (double 6 (double 6 (double 6 chain)))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) chain))))))
    (node
    (leaf (join 1 chain (join 2 chain (double 5 (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 2 chain (join 4 chain (double 7 (join 10 (double 5 chain) chain))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) chain))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (double 3 (join 2 chain (join 1 chain (join 8 (double 4 chain) (double 3 chain))))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (join 4 chain (double 3 chain))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (double 7 (double 7 (join 1 chain (double 7 chain)))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 chain)))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 12 (double 4 (double 4 chain)) chain)))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (double 6 (double 6 (double 6 (double 6 chain)))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (double 1 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 4 (double 4 chain))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 1 chain (join 4 chain (join 2 chain (double 1 (double 1 chain))))))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (double 5 (join 2 chain (join 3 chain (double 1 chain)))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 5 chain)))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 4 (double 4 chain))))))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 11 (join 6 (double 3 chain) chain)))))))
    (node
    (leaf (join 1 chain (join 2 chain (double 5 (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 2 chain (join 4 chain (double 5 (double 5 chain))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (double 5 (double 5 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 11 (join 6 (double 3 chain) (join 4 chain (join 1 chain (double 3 chain))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 4 (double 4 chain))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 4 chain)))))))))
    (node
    (leaf (join 1 chain (join 2 chain (double 5 (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 2 chain (join 4 chain (double 5 (double 5 chain))))))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 25 (double 11 (join 6 (double 3 chain) chain)) (double 1 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 25 (double 11 (join 6 (double 3 chain) chain)) (double 1 (double 1 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 7 (double 7 (double 7 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 chain)))))))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 11 (join 6 (double 3 chain) (join 4 chain (double 1 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (double 3 chain))))))))) (join 2 chain (join 3 chain (join 1 chain (join 16 (double 5 (join 10 (double 5 chain) chain)) (double 3 (double 3 chain))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) chain))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (double 3 chain))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (double 5 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (double 2 (double 5 chain)))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (double 3 (join 2 chain (double 3 chain))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 10 (double 5 chain) chain)))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 10 (double 5 chain) (double 1 chain)))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 2 chain)))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (double 1 (double 1 chain)))))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain)))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (double 5 (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 2 chain (join 4 chain (double 5 chain)))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 1 chain (double 7 (join 1 chain (join 4 chain (join 3 chain (double 2 chain)))))))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 7 (double 7 (double 9 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 3 chain (double 1 chain))))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (double 5 chain)))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (double 5 (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 2 chain (join 4 chain (double 5 (double 5 chain))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 3 chain)))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 3 (double 3 chain))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (double 5 (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 2 chain (join 4 chain (double 5 (double 5 chain))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain)))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 3 (double 3 chain))))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 3 (double 3 chain)))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (double 7 (double 7 (join 1 chain (double 7 chain)))))))))) (join 2 chain (join 3 chain (join 1 chain (join 16 (double 5 (join 10 (double 5 chain) chain)) (double 8 (join 6 (double 3 chain) (double 2 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 3 chain (join 2 chain (double 1 (double 1 chain))))))))))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (double 5 (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 2 chain (join 4 chain (double 5 (double 5 chain))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 7 (double 7 (double 9 chain))))))))
    (node
    (leaf (join 1 chain (join 2 chain (double 5 (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 2 chain (join 4 chain (double 5 (double 5 chain))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 (double 2 chain) (join 1 chain (join 3 chain (double 1 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 7 (double 7 (double 9 chain)))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (double 5 (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 2 chain (join 4 chain (double 5 chain)))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 (double 2 chain) chain)))))))))
    (node (node (node
    (leaf (join 1 chain (join 2 chain (double 5 (join 1 chain (join 4 chain (join 2 chain (join 3 chain (join 2 chain (join 4 chain (double 5 (double 5 chain))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 3 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (join 6 (double 3 chain) chain)))))))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 7 (double 7 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) (double 3 chain)))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 2 (join 2 chain (double 3 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (double 7 (double 7 (double 7 chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (double 2 chain))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 2 (double 2 chain)))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (double 3 chain))))))))) (join 2 chain (join 3 chain (join 1 chain (join 16 (double 5 (join 10 (double 5 chain) chain)) (double 3 (double 3 chain)))))))
    (node
    (leaf (double 9 (join 1 chain (join 2 chain (join 12 (double 6 chain) chain)))) (join 2 chain (join 3 chain (join 1 chain (join 16 (double 5 (join 10 (double 5 chain) chain)) (join 9 (double 3 (double 3 chain)) chain))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 3 chain (double 1 (double 1 chain))))))))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 6 (double 6 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 3 chain (double 1 chain)))))))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 chain)))))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 4 (join 8 (double 4 chain) chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 chain)))))))))) (join 2 chain (join 3 chain (join 1 chain (join 16 (double 5 (join 10 (double 5 chain) chain)) (double 3 (double 3 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 1 chain (join 16 (double 5 (join 10 (double 5 chain) chain)) (double 3 (join 6 (double 3 chain) chain)))))))))
    (node (node (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 chain (double 1 (double 1 chain))))))))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 1 chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) (join 4 chain (join 2 chain (join 1 chain (join 4 chain (double 1 chain)))))))))))) (join 2 chain (join 3 chain (double 6 (double 6 (double 6 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain))))))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) (join 2 chain (double 1 (double 7 (double 7 chain))))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 7 (join 2 chain (join 5 chain (join 2 (double 1 chain) chain))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 1 chain (double 7 chain)))))))) (join 2 chain (join 3 chain (double 6 (double 6 (double 6 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 4 (double 4 (double 4 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (join 2 (double 1 chain) (join 2 chain (join 3 chain (double 1 (double 1 chain))))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (double 2 (double 2 chain))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (join 2 (double 1 chain) chain))))))) (join 2 chain (join 3 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (double 1 chain))))))) (join 2 chain (join 3 chain (join 1 chain (join 15 (double 5 (double 5 chain)) (double 1 (double 1 chain)))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) chain)))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 3 (double 3 chain))))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 (double 3 (double 3 chain)))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain))))))
    (node (node
    (leaf (join 1 chain (join 2 chain (double 5 (join 1 chain (join 4 chain (double 5 chain)))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 2 chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) (double 2 chain))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))))
    (node
    (leaf (join 1 chain (join 2 chain (double 5 (join 1 chain (join 4 chain (double 5 chain)))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (join 9 (double 3 chain) chain)))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 1 chain (double 3 chain)))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (double 3 chain))))))))

/-- **Chunk 25 passes the certificate test** at its node (word length 19, masks 309019 and
215268); kernel-evaluated. -/
theorem chunk25_ok : ok 19 309019 215268 chunk25 = true := by decide +kernel

/-- The depth of chunk 25: the longest branch below the root of the chunk has 27 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk25_depth : depth chunk25 = 27 := by decide +kernel

end Erdos1183.CertChunks
