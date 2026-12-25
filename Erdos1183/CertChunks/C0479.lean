module

public import Erdos1183.CertCore

/-!
# Certificate chunk 479 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0110010001101000` of word length 16: the colour-`false` ranks are the mask `59865` and the
colour-`true` ranks the mask `5670`.  It has 6 leaves, 5 nodes and depth 4.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 479: the subtree below the word `0110010001101000`. -/
public def chunk479 : Cert :=
    (node
    (leaf (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 1 (double 1 chain)))))))) chain)
    (node
    (leaf (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 2 (double 2 chain))))))) chain)
    (node (node
    (leaf (double 4 (double 4 (join 3 chain (double 4 chain)))) (join 1 chain (join 1 chain (double 7 chain))))
    (leaf (join 3 chain (join 1 chain (double 7 (join 2 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 1 chain (double 7 chain)))))
    (node
    (leaf (double 4 (double 4 (join 3 chain (double 4 chain)))) (join 1 chain (join 1 chain (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 4 chain (double 1 chain)))))))))
    (leaf (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 1 chain))))))) (join 1 chain (join 1 chain (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 4 chain (double 1 (double 1 chain))))))))))))))

/-- **Chunk 479 passes the certificate test** at its node (word length 16, masks 59865 and
5670); kernel-evaluated. -/
theorem chunk479_ok : ok 16 59865 5670 chunk479 = true := by decide +kernel

/-- The depth of chunk 479: the longest branch below the root of the chunk has 4 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk479_depth : depth chunk479 = 4 := by decide +kernel

end Erdos1183.CertChunks
