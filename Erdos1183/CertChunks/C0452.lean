module

public import Erdos1183.CertCore

/-!
# Certificate chunk 452 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0110000` of word length 7: the colour-`false` ranks are the mask `121` and the
colour-`true` ranks the mask `6`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 452: the subtree below the word `0110000`. -/
public def chunk452 : Cert :=
    (leaf (join 3 chain (double 1 (double 1 chain))) chain)

/-- **Chunk 452 passes the certificate test** at its node (word length 7, masks 121 and
6); kernel-evaluated. -/
theorem chunk452_ok : ok 7 121 6 chunk452 = true := by decide +kernel

/-- The depth of chunk 452: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk452_depth : depth chunk452 = 0 := by decide +kernel

end Erdos1183.CertChunks
