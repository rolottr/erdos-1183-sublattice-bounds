module

public import Erdos1183.CertCore

/-!
# Certificate chunk 501 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0110011010000` of word length 13: the colour-`false` ranks are the mask `7833` and the
colour-`true` ranks the mask `358`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 501: the subtree below the word `0110011010000`. -/
public def chunk501 : Cert :=
    (leaf (join 3 chain (join 1 chain (join 3 chain (join 2 chain (double 1 (double 1 chain)))))) chain)

/-- **Chunk 501 passes the certificate test** at its node (word length 13, masks 7833 and
358); kernel-evaluated. -/
theorem chunk501_ok : ok 13 7833 358 chunk501 = true := by decide +kernel

/-- The depth of chunk 501: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk501_depth : depth chunk501 = 0 := by decide +kernel

end Erdos1183.CertChunks
