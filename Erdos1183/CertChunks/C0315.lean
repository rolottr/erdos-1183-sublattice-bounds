module

public import Erdos1183.CertCore

/-!
# Certificate chunk 315 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01001110000` of word length 11: the colour-`false` ranks are the mask `1933` and the
colour-`true` ranks the mask `114`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 315: the subtree below the word `01001110000`. -/
public def chunk315 : Cert :=
    (leaf (join 2 chain (join 1 chain (join 4 chain (double 1 (double 1 chain))))) (join 1 chain (join 3 chain (double 1 chain))))

/-- **Chunk 315 passes the certificate test** at its node (word length 11, masks 1933 and
114); kernel-evaluated. -/
theorem chunk315_ok : ok 11 1933 114 chunk315 = true := by decide +kernel

/-- The depth of chunk 315: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk315_depth : depth chunk315 = 0 := by decide +kernel

end Erdos1183.CertChunks
