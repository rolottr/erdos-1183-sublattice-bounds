module

public import Erdos1183.CertCore

/-!
# Certificate chunk 528 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01100111011010000` of word length 17: the colour-`false` ranks are the mask `125209` and the
colour-`true` ranks the mask `5862`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 528: the subtree below the word `01100111011010000`. -/
public def chunk528 : Cert :=
    (leaf (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 2 chain (double 1 (double 1 chain))))))) (join 1 chain (join 1 chain (join 3 chain (join 1 chain (double 3 chain))))))

/-- **Chunk 528 passes the certificate test** at its node (word length 17, masks 125209 and
5862); kernel-evaluated. -/
theorem chunk528_ok : ok 17 125209 5862 chunk528 = true := by decide +kernel

/-- The depth of chunk 528: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk528_depth : depth chunk528 = 0 := by decide +kernel

end Erdos1183.CertChunks
