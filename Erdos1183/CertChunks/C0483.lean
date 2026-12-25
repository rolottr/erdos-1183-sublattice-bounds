module

public import Erdos1183.CertCore

/-!
# Certificate chunk 483 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01100100011011` of word length 14: the colour-`false` ranks are the mask `2521` and the
colour-`true` ranks the mask `13862`.  It has 6 leaves, 5 nodes and depth 4.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 483: the subtree below the word `01100100011011`. -/
public def chunk483 : Cert :=
    (node (node (leaf (double 4 (double 4 chain)) (join 1 chain (double 4 (double 4 chain)))) (node
    (node
    (leaf (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain)))))) (join 1 chain (join 1 chain (join 3 chain (join 4 chain (double 3 chain))))))
    (leaf (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 6 (double 3 chain) chain))))) (join 1 chain (double 4 (double 4 (double 4 chain))))))
    (leaf (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain))))) (join 1 chain (join 1 chain (join 3 chain (join 4 chain (double 1 (double 3 chain)))))))))
    (node
    (leaf (double 4 (double 4 chain)) (join 1 chain (double 4 (join 8 (double 4 chain) chain))))
    (leaf (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))) (join 1 chain (join 1 chain (join 3 chain (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))))

/-- **Chunk 483 passes the certificate test** at its node (word length 14, masks 2521 and
13862); kernel-evaluated. -/
theorem chunk483_ok : ok 14 2521 13862 chunk483 = true := by decide +kernel

/-- The depth of chunk 483: the longest branch below the root of the chunk has 4 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk483_depth : depth chunk483 = 4 := by decide +kernel

end Erdos1183.CertChunks
