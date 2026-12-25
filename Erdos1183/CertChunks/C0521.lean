module

public import Erdos1183.CertCore

/-!
# Certificate chunk 521 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0110011101001001` of word length 16: the colour-`false` ranks are the mask `27929` and the
colour-`true` ranks the mask `37606`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 521: the subtree below the word `0110011101001001`. -/
public def chunk521 : Cert :=
    (leaf (join 3 chain (join 1 chain (join 4 chain (double 3 chain)))) (join 1 chain (join 1 chain (join 3 chain (join 1 chain (double 3 (double 3 chain)))))))

/-- **Chunk 521 passes the certificate test** at its node (word length 16, masks 27929 and
37606); kernel-evaluated. -/
theorem chunk521_ok : ok 16 27929 37606 chunk521 = true := by decide +kernel

/-- The depth of chunk 521: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk521_depth : depth chunk521 = 0 := by decide +kernel

end Erdos1183.CertChunks
