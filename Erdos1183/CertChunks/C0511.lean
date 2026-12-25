module

public import Erdos1183.CertCore

/-!
# Certificate chunk 511 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0110011011` of word length 10: the colour-`false` ranks are the mask `153` and the
colour-`true` ranks the mask `870`.  It has 8 leaves, 7 nodes and depth 5.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 511: the subtree below the word `0110011011`. -/
public def chunk511 : Cert :=
    (node (node (node
    (leaf (join 3 chain (join 1 chain (join 6 (double 3 chain) (double 1 chain)))) (join 1 chain (join 1 chain (double 3 chain))))
    (leaf (join 3 chain (join 1 chain (join 6 (double 3 chain) chain))) (join 1 chain (double 4 (join 1 chain (double 3 chain))))))
    (leaf (join 3 chain (join 1 chain (double 3 chain))) (join 1 chain (join 1 chain (double 3 chain)))))
    (node (node (node (node
    (leaf (join 11 (double 4 chain) (double 1 (double 1 chain))) (join 1 chain (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 1 chain)))))))
    (leaf (join 11 (double 4 chain) (double 1 chain)) (join 1 chain (double 4 (double 4 chain)))))
    (leaf (join 11 (double 4 chain) chain) (join 1 chain (double 4 (double 4 chain)))))
    (leaf (double 4 chain) (join 1 chain (join 1 chain (join 3 chain (join 1 chain (double 2 (double 2 chain))))))))
    (leaf chain (join 1 chain (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))

/-- **Chunk 511 passes the certificate test** at its node (word length 10, masks 153 and
870); kernel-evaluated. -/
theorem chunk511_ok : ok 10 153 870 chunk511 = true := by decide +kernel

/-- The depth of chunk 511: the longest branch below the root of the chunk has 5 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk511_depth : depth chunk511 = 5 := by decide +kernel

end Erdos1183.CertChunks
