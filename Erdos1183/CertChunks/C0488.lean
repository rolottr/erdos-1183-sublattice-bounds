module

public import Erdos1183.CertCore

/-!
# Certificate chunk 488 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`011001001` of word length 9: the colour-`false` ranks are the mask `217` and the
colour-`true` ranks the mask `294`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 488: the subtree below the word `011001001`. -/
public def chunk488 : Cert :=
    (leaf (double 3 chain) (join 1 chain (join 1 chain (double 3 chain))))

/-- **Chunk 488 passes the certificate test** at its node (word length 9, masks 217 and
294); kernel-evaluated. -/
theorem chunk488_ok : ok 9 217 294 chunk488 = true := by decide +kernel

/-- The depth of chunk 488: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk488_depth : depth chunk488 = 0 := by decide +kernel

end Erdos1183.CertChunks
