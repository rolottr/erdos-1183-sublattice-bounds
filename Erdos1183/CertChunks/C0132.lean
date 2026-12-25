module

public import Erdos1183.CertCore

/-!
# Certificate chunk 132 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001100010010110` of word length 15: the colour-`false` ranks are the mask `19315` and the
colour-`true` ranks the mask `13452`.  It has 5 leaves, 4 nodes and depth 3.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 132: the subtree below the word `001100010010110`. -/
public def chunk132 : Cert :=
    (node (node (node
    (leaf (join 1 chain (join 3 chain (join 1 chain (double 3 (double 3 (double 3 chain)))))) chain)
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 chain) (double 1 chain))))) (join 2 chain (double 5 (double 5 chain)))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 chain) chain)))) (join 2 chain (join 1 chain (join 4 chain (double 3 (double 3 chain)))))))
    (node
    (leaf (double 5 (join 1 chain (double 5 chain))) (join 2 chain (join 1 chain (join 4 chain (double 3 chain)))))
    (leaf (join 1 chain (join 3 chain (join 1 chain (double 3 chain)))) (join 2 chain (join 1 chain (join 4 chain (double 3 chain)))))))

/-- **Chunk 132 passes the certificate test** at its node (word length 15, masks 19315 and
13452); kernel-evaluated. -/
theorem chunk132_ok : ok 15 19315 13452 chunk132 = true := by decide +kernel

/-- The depth of chunk 132: the longest branch below the root of the chunk has 3 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk132_depth : depth chunk132 = 3 := by decide +kernel

end Erdos1183.CertChunks
