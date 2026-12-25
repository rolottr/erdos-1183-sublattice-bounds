module

public import Erdos1183.CertCore

/-!
# Certificate chunk 349 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010100100` of word length 9: the colour-`false` ranks are the mask `437` and the
colour-`true` ranks the mask `74`.  It has 17 leaves, 16 nodes and depth 8.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 349: the subtree below the word `010100100`. -/
public def chunk349 : Cert :=
    (node (node
    (leaf (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 1 (double 1 chain))))) chain)
    (node (leaf (join 4 (double 2 chain) (join 1 chain (double 2 (double 2 chain)))) chain) (node
    (node (node (leaf (double 5 (join 4 (double 2 chain) (join 3 chain (double 1 chain)))) chain)
    (node (node (leaf (double 4 (double 4 chain)) chain)
    (leaf (join 13 (double 4 (double 4 chain)) chain) (join 1 chain (double 5 (double 5 chain)))))
    (leaf (double 4 (double 4 chain)) (join 1 chain (join 2 chain (join 3 chain (double 4 chain)))))))
    (node (node (node (leaf (double 4 (double 4 (double 4 chain))) chain)
    (leaf (join 14 (double 2 (double 5 chain)) chain) (join 1 chain (double 5 (double 5 chain)))))
    (leaf (double 2 (double 5 chain)) (join 1 chain (join 2 chain (join 3 chain (join 4 chain (join 1 chain (double 2 chain))))))))
    (node (node (leaf (double 4 (double 4 (double 4 chain))) chain)
    (leaf (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain))))) (join 1 chain (join 2 chain (join 3 chain (join 4 chain (double 3 chain)))))))
    (node
    (leaf (double 4 (double 4 (double 4 chain))) (join 1 chain (join 2 chain (join 3 chain (join 4 chain (join 1 chain (join 2 chain (double 1 chain))))))))
    (leaf (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))) (join 1 chain (join 2 chain (join 3 chain (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))))
    (leaf (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 1 chain)))) (join 1 chain (join 2 chain (join 3 chain (join 4 chain (double 1 chain)))))))))
    (node
    (leaf (double 2 (join 2 chain (double 3 chain))) (join 1 chain (join 2 chain (double 3 chain))))
    (node
    (leaf (join 2 chain (double 3 chain)) (join 1 chain (join 2 chain (join 6 (double 3 chain) chain))))
    (leaf (join 2 chain (double 3 chain)) (join 1 chain (join 2 chain (join 6 (double 3 chain) (double 1 chain))))))))

/-- **Chunk 349 passes the certificate test** at its node (word length 9, masks 437 and
74); kernel-evaluated. -/
theorem chunk349_ok : ok 9 437 74 chunk349 = true := by decide +kernel

/-- The depth of chunk 349: the longest branch below the root of the chunk has 8 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk349_depth : depth chunk349 = 8 := by decide +kernel

end Erdos1183.CertChunks
