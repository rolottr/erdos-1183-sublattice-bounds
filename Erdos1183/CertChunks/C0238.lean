module

public import Erdos1183.CertCore

/-!
# Certificate chunk 238 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00111011011` of word length 11: the colour-`false` ranks are the mask `291` and the
colour-`true` ranks the mask `1756`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 238: the subtree below the word `00111011011`. -/
public def chunk238 : Cert :=
    (leaf chain (join 2 chain (double 1 (join 1 chain (double 3 chain)))))

/-- **Chunk 238 passes the certificate test** at its node (word length 11, masks 291 and
1756); kernel-evaluated. -/
theorem chunk238_ok : ok 11 291 1756 chunk238 = true := by decide +kernel

/-- The depth of chunk 238: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk238_depth : depth chunk238 = 0 := by decide +kernel

end Erdos1183.CertChunks
