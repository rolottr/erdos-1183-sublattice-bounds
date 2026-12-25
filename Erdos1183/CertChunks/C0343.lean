module

public import Erdos1183.CertCore

/-!
# Certificate chunk 343 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010011101101001` of word length 15: the colour-`false` ranks are the mask `13453` and the
colour-`true` ranks the mask `19314`.  It has 5 leaves, 4 nodes and depth 3.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 343: the subtree below the word `010011101101001`. -/
public def chunk343 : Cert :=
    (node (node
    (leaf (join 2 chain (join 1 chain (join 4 chain (double 3 chain)))) (join 1 chain (join 3 chain (join 1 chain (double 3 chain)))))
    (leaf (join 2 chain (join 1 chain (join 4 chain (double 3 chain)))) (join 1 chain (double 5 (double 5 chain)))))
    (node
    (leaf (join 2 chain (join 1 chain (join 4 chain (double 3 (double 3 chain))))) (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 chain) chain)))))
    (node
    (leaf (join 2 chain (double 5 (double 5 chain))) (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 chain) (double 1 chain))))))
    (leaf chain (join 1 chain (join 3 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))))

/-- **Chunk 343 passes the certificate test** at its node (word length 15, masks 13453 and
19314); kernel-evaluated. -/
theorem chunk343_ok : ok 15 13453 19314 chunk343 = true := by decide +kernel

/-- The depth of chunk 343: the longest branch below the root of the chunk has 3 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk343_depth : depth chunk343 = 3 := by decide +kernel

end Erdos1183.CertChunks
