module

public import Erdos1183.CertCore

/-!
# Certificate chunk 216 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00111000` of word length 8: the colour-`false` ranks are the mask `227` and the
colour-`true` ranks the mask `28`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 216: the subtree below the word `00111000`. -/
public def chunk216 : Cert :=
    (leaf (join 1 chain (join 4 chain (double 1 chain))) (join 2 chain (double 1 chain)))

/-- **Chunk 216 passes the certificate test** at its node (word length 8, masks 227 and
28); kernel-evaluated. -/
theorem chunk216_ok : ok 8 227 28 chunk216 = true := by decide +kernel

/-- The depth of chunk 216: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk216_depth : depth chunk216 = 0 := by decide +kernel

end Erdos1183.CertChunks
