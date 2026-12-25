module

public import Erdos1183.CertCore

/-!
# Certificate chunk 249 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0100100010` of word length 10: the colour-`false` ranks are the mask `749` and the
colour-`true` ranks the mask `274`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 249: the subtree below the word `0100100010`. -/
public def chunk249 : Cert :=
    (leaf (join 2 chain (join 1 chain (double 2 (double 2 chain)))) chain)

/-- **Chunk 249 passes the certificate test** at its node (word length 10, masks 749 and
274); kernel-evaluated. -/
theorem chunk249_ok : ok 10 749 274 chunk249 = true := by decide +kernel

/-- The depth of chunk 249: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk249_depth : depth chunk249 = 0 := by decide +kernel

end Erdos1183.CertChunks
