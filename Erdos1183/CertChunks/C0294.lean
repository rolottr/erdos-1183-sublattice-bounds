module

public import Erdos1183.CertCore

/-!
# Certificate chunk 294 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0100110001011011101` of word length 19: the colour-`false` ranks are the mask `140749` and the
colour-`true` ranks the mask `383538`.  It has 5 leaves, 4 nodes and depth 3.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 294: the subtree below the word `0100110001011011101`. -/
public def chunk294 : Cert :=
    (node (node (node
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (join 2 chain (double 1 chain))))))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) chain)))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (double 3 (double 3 (double 3 chain)))))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) chain)))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 (double 2 chain)))))))))))
    (node
    (leaf (double 3 (double 7 chain)) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 6 (double 2 (double 2 chain)) chain))))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) chain)))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 (double 2 chain))))))))))))

/-- **Chunk 294 passes the certificate test** at its node (word length 19, masks 140749 and
383538); kernel-evaluated. -/
theorem chunk294_ok : ok 19 140749 383538 chunk294 = true := by decide +kernel

/-- The depth of chunk 294: the longest branch below the root of the chunk has 3 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk294_depth : depth chunk294 = 3 := by decide +kernel

end Erdos1183.CertChunks
