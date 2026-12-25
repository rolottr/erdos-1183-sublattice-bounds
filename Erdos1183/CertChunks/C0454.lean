module

public import Erdos1183.CertCore

/-!
# Certificate chunk 454 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`011000100100` of word length 12: the colour-`false` ranks are the mask `3513` and the
colour-`true` ranks the mask `582`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 454: the subtree below the word `011000100100`. -/
public def chunk454 : Cert :=
    (leaf (join 3 chain (double 1 (join 1 chain (double 3 chain)))) chain)

/-- **Chunk 454 passes the certificate test** at its node (word length 12, masks 3513 and
582); kernel-evaluated. -/
theorem chunk454_ok : ok 12 3513 582 chunk454 = true := by decide +kernel

/-- The depth of chunk 454: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk454_depth : depth chunk454 = 0 := by decide +kernel

end Erdos1183.CertChunks
