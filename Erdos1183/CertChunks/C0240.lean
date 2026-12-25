module

public import Erdos1183.CertCore

/-!
# Certificate chunk 240 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001111` of word length 6: the colour-`false` ranks are the mask `3` and the
colour-`true` ranks the mask `60`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 240: the subtree below the word `001111`. -/
public def chunk240 : Cert :=
    (leaf chain (join 2 chain (double 1 (double 1 chain))))

/-- **Chunk 240 passes the certificate test** at its node (word length 6, masks 3 and
60); kernel-evaluated. -/
theorem chunk240_ok : ok 6 3 60 chunk240 = true := by decide +kernel

/-- The depth of chunk 240: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk240_depth : depth chunk240 = 0 := by decide +kernel

end Erdos1183.CertChunks
