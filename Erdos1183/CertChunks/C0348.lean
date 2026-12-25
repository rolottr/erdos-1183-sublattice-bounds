module

public import Erdos1183.CertCore

/-!
# Certificate chunk 348 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0101000` of word length 7: the colour-`false` ranks are the mask `117` and the
colour-`true` ranks the mask `10`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 348: the subtree below the word `0101000`. -/
public def chunk348 : Cert :=
    (leaf (double 2 (double 2 chain)) chain)

/-- **Chunk 348 passes the certificate test** at its node (word length 7, masks 117 and
10); kernel-evaluated. -/
theorem chunk348_ok : ok 7 117 10 chunk348 = true := by decide +kernel

/-- The depth of chunk 348: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk348_depth : depth chunk348 = 0 := by decide +kernel

end Erdos1183.CertChunks
