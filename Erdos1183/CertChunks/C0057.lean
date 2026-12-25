module

public import Erdos1183.CertCore

/-!
# Certificate chunk 57 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0010100100` of word length 10: the colour-`false` ranks are the mask `875` and the
colour-`true` ranks the mask `148`.  It has 12 leaves, 11 nodes and depth 8.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 57: the subtree below the word `0010100100`. -/
public def chunk57 : Cert :=
    (node (node
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 1 (double 1 chain)))))) chain)
    (node (leaf (double 3 (double 3 (double 3 chain))) chain) (node (node
    (leaf (double 5 (join 1 chain (join 4 (double 2 chain) chain))) chain) (node
    (leaf (double 5 (join 1 chain (join 4 (double 2 chain) chain))) chain) (node (node
    (leaf (join 1 chain (double 4 (double 4 (double 4 chain)))) chain)
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))))) (join 2 chain (join 2 chain (join 3 chain (join 4 chain (double 3 chain)))))))
    (leaf (double 5 (join 1 chain (join 4 (double 2 chain) chain))) (join 2 chain (join 2 chain (join 3 chain (join 4 chain (join 1 chain (join 2 chain (double 1 chain)))))))))))
    (node
    (leaf (double 5 (join 1 chain (join 4 (double 2 chain) chain))) (join 2 chain (join 2 chain (join 3 chain (join 4 chain (double 1 chain))))))
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (double 1 chain))))) (join 2 chain (join 2 chain (join 3 chain (join 4 chain (double 1 (double 1 chain)))))))))))
    (node (leaf (double 3 (double 3 chain)) (join 2 chain (join 2 chain (double 3 chain)))) (node
    (leaf (double 3 (double 3 (double 3 chain))) (join 2 chain (join 2 chain (join 6 (double 3 chain) chain))))
    (leaf (join 1 chain (join 2 chain (double 3 chain))) (join 2 chain (join 2 chain (join 6 (double 3 chain) (double 1 chain))))))))

/-- **Chunk 57 passes the certificate test** at its node (word length 10, masks 875 and
148); kernel-evaluated. -/
theorem chunk57_ok : ok 10 875 148 chunk57 = true := by decide +kernel

/-- The depth of chunk 57: the longest branch below the root of the chunk has 8 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk57_depth : depth chunk57 = 8 := by decide +kernel

end Erdos1183.CertChunks
