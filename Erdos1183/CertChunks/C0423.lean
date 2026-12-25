module

public import Erdos1183.CertCore

/-!
# Certificate chunk 423 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01011010001110011` of word length 17: the colour-`false` ranks are the mask `25509` and the
colour-`true` ranks the mask `105562`.  It has 15 leaves, 14 nodes and depth 5.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 423: the subtree below the word `01011010001110011`. -/
public def chunk423 : Cert :=
    (node (node (node (node
    (leaf (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 3 chain (double 1 (double 1 chain))))))))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain)))))))
    (node
    (leaf (join 2 chain (join 3 chain (double 4 (double 4 (double 4 chain))))) (join 1 chain (double 5 (double 5 chain))))
    (leaf (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 3 chain (double 1 chain)))))))) (join 1 chain (double 5 (double 5 chain))))))
    (node (node
    (leaf (join 2 chain (join 3 chain (double 4 (double 4 (double 4 chain))))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 4 chain (join 1 chain (double 4 chain))))))))
    (leaf (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 9 (double 4 chain) chain))))) (join 1 chain (double 5 (double 5 (double 5 chain))))))
    (leaf (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (double 4 chain))))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 4 chain (double 1 (join 1 chain (double 4 chain)))))))))))
    (node (node (node
    (leaf (join 2 chain (join 3 chain (double 4 (double 4 (double 4 chain))))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain)))))))
    (leaf (join 2 chain (double 6 (double 6 chain))) (join 1 chain (double 5 (double 5 (double 5 chain))))))
    (node
    (leaf (join 2 chain (join 3 chain (double 4 (double 4 (double 4 chain))))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (double 2 chain))))))))))
    (leaf (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain)))) (join 1 chain (double 5 (double 5 chain))))))
    (node (node
    (leaf (join 2 chain (join 3 chain (double 4 (double 4 (double 4 chain))))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (double 3 chain))))))))
    (leaf (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (double 3 chain))))))) (join 1 chain (double 5 (double 5 (double 5 chain))))))
    (node
    (leaf (join 2 chain (join 3 chain (double 4 (double 4 (double 4 chain))))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (double 1 chain)))))))))))
    (leaf (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain)))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))))))))
    (leaf (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain)))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (double 5 (join 4 chain (double 1 chain)))))))))

/-- **Chunk 423 passes the certificate test** at its node (word length 17, masks 25509 and
105562); kernel-evaluated. -/
theorem chunk423_ok : ok 17 25509 105562 chunk423 = true := by decide +kernel

/-- The depth of chunk 423: the longest branch below the root of the chunk has 5 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk423_depth : depth chunk423 = 5 := by decide +kernel

end Erdos1183.CertChunks
