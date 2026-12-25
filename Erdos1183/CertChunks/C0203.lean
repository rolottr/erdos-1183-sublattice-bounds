module

public import Erdos1183.CertCore

/-!
# Certificate chunk 203 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0011011001` of word length 10: the colour-`false` ranks are the mask `403` and the
colour-`true` ranks the mask `620`.  It has 12 leaves, 11 nodes and depth 8.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 203: the subtree below the word `0011011001`. -/
public def chunk203 : Cert :=
    (node (leaf (join 1 chain (double 3 (double 3 chain))) (join 2 chain (double 3 chain))) (node
    (node (node (node
    (leaf (join 1 chain (join 6 (double 3 chain) (join 1 chain (join 3 chain (double 1 (double 1 chain)))))) (join 2 chain (join 7 (double 3 chain) chain)))
    (node
    (leaf (double 4 (double 4 chain)) (join 2 chain (join 1 chain (join 2 chain (double 4 chain)))))
    (node
    (leaf (double 4 (double 4 (double 4 chain))) (join 2 chain (join 1 chain (join 2 chain (join 9 (double 4 chain) chain)))))
    (leaf (join 1 chain (join 6 (double 3 chain) (join 1 chain (join 3 chain (double 1 chain))))) (join 2 chain (join 1 chain (join 2 chain (join 9 (double 4 chain) (double 1 chain)))))))))
    (node (node
    (leaf (double 4 (double 4 chain)) (join 2 chain (join 1 chain (join 2 chain (double 4 chain)))))
    (node
    (leaf (double 4 (double 4 (double 4 chain))) (join 2 chain (join 1 chain (join 2 chain (join 8 (double 4 chain) chain)))))
    (node
    (leaf (join 1 chain (join 6 (double 3 chain) (join 1 chain (double 3 (double 3 chain))))) (join 2 chain (join 1 chain (join 2 chain (join 8 (double 4 chain) chain)))))
    (leaf (double 7 (join 1 chain (double 3 chain))) (join 2 chain (join 1 chain (join 2 chain (join 8 (double 4 chain) (join 2 chain (double 1 chain))))))))))
    (leaf (join 1 chain (join 3 chain (double 4 chain))) (join 2 chain (double 4 (double 4 chain))))))
    (leaf (join 1 chain (join 6 (double 3 chain) chain)) (join 2 chain (double 3 (join 1 chain (double 3 chain))))))
    (leaf (join 1 chain (join 6 (double 3 chain) chain)) (join 2 chain (join 7 (double 3 chain) (double 1 chain))))))

/-- **Chunk 203 passes the certificate test** at its node (word length 10, masks 403 and
620); kernel-evaluated. -/
theorem chunk203_ok : ok 10 403 620 chunk203 = true := by decide +kernel

/-- The depth of chunk 203: the longest branch below the root of the chunk has 8 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk203_depth : depth chunk203 = 8 := by decide +kernel

end Erdos1183.CertChunks
