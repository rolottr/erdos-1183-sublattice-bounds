module

public import Erdos1183.CertCore

/-!
# Certificate chunk 108 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0010110110` of word length 10: the colour-`false` ranks are the mask `587` and the
colour-`true` ranks the mask `436`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 108: the subtree below the word `0010110110`. -/
public def chunk108 : Cert :=
    (leaf (double 3 (double 3 chain)) (join 2 chain (double 3 chain)))

/-- **Chunk 108 passes the certificate test** at its node (word length 10, masks 587 and
436); kernel-evaluated. -/
theorem chunk108_ok : ok 10 587 436 chunk108 = true := by decide +kernel

/-- The depth of chunk 108: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk108_depth : depth chunk108 = 0 := by decide +kernel

end Erdos1183.CertChunks
