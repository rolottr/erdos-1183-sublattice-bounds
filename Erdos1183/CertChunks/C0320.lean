module

public import Erdos1183.CertCore

/-!
# Certificate chunk 320 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010011100010111` of word length 15: the colour-`false` ranks are the mask `2957` and the
colour-`true` ranks the mask `29810`.  It has 2 leaves, 1 nodes and depth 1.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 320: the subtree below the word `010011100010111`. -/
public def chunk320 : Cert :=
    (node
    (leaf (join 2 chain (join 1 chain (double 4 (double 4 chain)))) (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 chain)))))))
    (leaf (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain)))) (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 (double 1 chain)))))))))

/-- **Chunk 320 passes the certificate test** at its node (word length 15, masks 2957 and
29810); kernel-evaluated. -/
theorem chunk320_ok : ok 15 2957 29810 chunk320 = true := by decide +kernel

/-- The depth of chunk 320: the longest branch below the root of the chunk has 1 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk320_depth : depth chunk320 = 1 := by decide +kernel

end Erdos1183.CertChunks
