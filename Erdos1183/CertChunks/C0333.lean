module

public import Erdos1183.CertCore

/-!
# Certificate chunk 333 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01001110101` of word length 11: the colour-`false` ranks are the mask `653` and the
colour-`true` ranks the mask `1394`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 333: the subtree below the word `01001110101`. -/
public def chunk333 : Cert :=
    (leaf chain (join 1 chain (join 3 chain (double 2 (double 2 chain)))))

/-- **Chunk 333 passes the certificate test** at its node (word length 11, masks 653 and
1394); kernel-evaluated. -/
theorem chunk333_ok : ok 11 653 1394 chunk333 = true := by decide +kernel

/-- The depth of chunk 333: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk333_depth : depth chunk333 = 0 := by decide +kernel

end Erdos1183.CertChunks
