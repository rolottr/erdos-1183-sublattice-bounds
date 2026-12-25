module

public import Erdos1183.CertCore

/-!
# Certificate chunk 248 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010010000` of word length 9: the colour-`false` ranks are the mask `493` and the
colour-`true` ranks the mask `18`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 248: the subtree below the word `010010000`. -/
public def chunk248 : Cert :=
    (leaf (join 2 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))) chain)

/-- **Chunk 248 passes the certificate test** at its node (word length 9, masks 493 and
18); kernel-evaluated. -/
theorem chunk248_ok : ok 9 493 18 chunk248 = true := by decide +kernel

/-- The depth of chunk 248: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk248_depth : depth chunk248 = 0 := by decide +kernel

end Erdos1183.CertChunks
