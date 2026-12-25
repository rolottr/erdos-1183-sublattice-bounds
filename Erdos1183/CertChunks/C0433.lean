module

public import Erdos1183.CertCore

/-!
# Certificate chunk 433 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010110110` of word length 9: the colour-`false` ranks are the mask `293` and the
colour-`true` ranks the mask `218`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 433: the subtree below the word `010110110`. -/
public def chunk433 : Cert :=
    (leaf (join 2 chain (double 3 chain)) (join 1 chain (double 3 chain)))

/-- **Chunk 433 passes the certificate test** at its node (word length 9, masks 293 and
218); kernel-evaluated. -/
theorem chunk433_ok : ok 9 293 218 chunk433 = true := by decide +kernel

/-- The depth of chunk 433: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk433_depth : depth chunk433 = 0 := by decide +kernel

end Erdos1183.CertChunks
