module

public import Erdos1183.CertCore

/-!
# Certificate chunk 289 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010011000101101110000` of word length 21: the colour-`false` ranks are the mask `1975757` and the
colour-`true` ranks the mask `121394`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 289: the subtree below the word `010011000101101110000`. -/
public def chunk289 : Cert :=
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (double 1 (double 1 chain))))))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 chain)))))))))

/-- **Chunk 289 passes the certificate test** at its node (word length 21, masks 1975757 and
121394); kernel-evaluated. -/
theorem chunk289_ok : ok 21 1975757 121394 chunk289 = true := by decide +kernel

/-- The depth of chunk 289: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk289_depth : depth chunk289 = 0 := by decide +kernel

end Erdos1183.CertChunks
