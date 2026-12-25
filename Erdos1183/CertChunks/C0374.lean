module

public import Erdos1183.CertCore

/-!
# Certificate chunk 374 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010110010000` of word length 12: the colour-`false` ranks are the mask `3941` and the
colour-`true` ranks the mask `154`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 374: the subtree below the word `010110010000`. -/
public def chunk374 : Cert :=
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))) chain)

/-- **Chunk 374 passes the certificate test** at its node (word length 12, masks 3941 and
154); kernel-evaluated. -/
theorem chunk374_ok : ok 12 3941 154 chunk374 = true := by decide +kernel

/-- The depth of chunk 374: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk374_depth : depth chunk374 = 0 := by decide +kernel

end Erdos1183.CertChunks
