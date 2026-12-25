module

public import Erdos1183.CertCore

/-!
# Certificate chunk 277 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010011000100101110000` of word length 21: the colour-`false` ranks are the mask `1977805` and the
colour-`true` ranks the mask `119346`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 277: the subtree below the word `010011000100101110000`. -/
public def chunk277 : Cert :=
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (double 1 (double 1 chain)))))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 2 chain (double 1 chain))))))))

/-- **Chunk 277 passes the certificate test** at its node (word length 21, masks 1977805 and
119346); kernel-evaluated. -/
theorem chunk277_ok : ok 21 1977805 119346 chunk277 = true := by decide +kernel

/-- The depth of chunk 277: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk277_depth : depth chunk277 = 0 := by decide +kernel

end Erdos1183.CertChunks
