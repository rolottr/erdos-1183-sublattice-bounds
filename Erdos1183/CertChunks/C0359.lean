module

public import Erdos1183.CertCore

/-!
# Certificate chunk 359 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010110001000` of word length 12: the colour-`false` ranks are the mask `3813` and the
colour-`true` ranks the mask `282`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 359: the subtree below the word `010110001000`. -/
public def chunk359 : Cert :=
    (leaf (join 2 chain (double 4 (join 3 chain (double 1 chain)))) chain)

/-- **Chunk 359 passes the certificate test** at its node (word length 12, masks 3813 and
282); kernel-evaluated. -/
theorem chunk359_ok : ok 12 3813 282 chunk359 = true := by decide +kernel

/-- The depth of chunk 359: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk359_depth : depth chunk359 = 0 := by decide +kernel

end Erdos1183.CertChunks
