module

public import Erdos1183.CertCore

/-!
# Certificate chunk 73 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0010110001000` of word length 13: the colour-`false` ranks are the mask `7627` and the
colour-`true` ranks the mask `564`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 73: the subtree below the word `0010110001000`. -/
public def chunk73 : Cert :=
    (leaf (join 1 chain (join 2 chain (double 4 (join 3 chain (double 1 chain))))) chain)

/-- **Chunk 73 passes the certificate test** at its node (word length 13, masks 7627 and
564); kernel-evaluated. -/
theorem chunk73_ok : ok 13 7627 564 chunk73 = true := by decide +kernel

/-- The depth of chunk 73: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk73_depth : depth chunk73 = 0 := by decide +kernel

end Erdos1183.CertChunks
