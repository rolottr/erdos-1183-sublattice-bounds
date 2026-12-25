module

public import Erdos1183.CertCore

/-!
# Certificate chunk 236 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0011101101001` of word length 13: the colour-`false` ranks are the mask `3363` and the
colour-`true` ranks the mask `4828`.  It has 8 leaves, 7 nodes and depth 5.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 236: the subtree below the word `0011101101001`. -/
public def chunk236 : Cert :=
    (node (node
    (leaf (join 1 chain (join 4 chain (double 3 chain))) (join 2 chain (join 1 chain (double 3 chain))))
    (node (node (node
    (leaf (join 1 chain (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 2 (double 2 chain))))))) (join 2 chain (join 1 chain (join 9 (double 3 chain) chain))))
    (leaf (join 1 chain (join 4 chain (join 3 chain (join 2 chain (join 1 chain (join 4 (double 2 chain) chain)))))) (join 2 chain (double 5 (double 5 chain)))))
    (leaf (join 1 chain (join 4 chain (join 3 chain (join 2 chain (join 1 chain (double 2 chain)))))) (join 2 chain (join 1 chain (join 9 (double 3 chain) (double 2 chain))))))
    (leaf (join 1 chain (join 4 chain (double 3 chain))) (join 2 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))))
    (node
    (leaf (join 1 chain (join 4 chain (double 3 (double 3 chain)))) (join 2 chain (join 1 chain (join 9 (double 3 chain) chain))))
    (node
    (leaf (double 5 (double 5 chain)) (join 2 chain (join 1 chain (join 9 (double 3 chain) (double 1 chain)))))
    (leaf chain (join 2 chain (join 1 chain (double 3 (double 3 (double 3 chain)))))))))

/-- **Chunk 236 passes the certificate test** at its node (word length 13, masks 3363 and
4828); kernel-evaluated. -/
theorem chunk236_ok : ok 13 3363 4828 chunk236 = true := by decide +kernel

/-- The depth of chunk 236: the longest branch below the root of the chunk has 5 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk236_depth : depth chunk236 = 5 := by decide +kernel

end Erdos1183.CertChunks
