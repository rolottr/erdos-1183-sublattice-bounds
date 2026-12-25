module

public import Erdos1183.CertCore

/-!
# Certificate chunk 7 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00100100` of word length 8: the colour-`false` ranks are the mask `219` and the
colour-`true` ranks the mask `36`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 7: the subtree below the word `00100100`. -/
public def chunk7 : Cert :=
    (leaf (double 1 (double 3 chain)) chain)

/-- **Chunk 7 passes the certificate test** at its node (word length 8, masks 219 and
36); kernel-evaluated. -/
theorem chunk7_ok : ok 8 219 36 chunk7 = true := by decide +kernel

/-- The depth of chunk 7: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk7_depth : depth chunk7 = 0 := by decide +kernel

end Erdos1183.CertChunks
