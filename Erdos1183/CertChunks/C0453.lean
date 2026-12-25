module

public import Erdos1183.CertCore

/-!
# Certificate chunk 453 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0110001000` of word length 10: the colour-`false` ranks are the mask `953` and the
colour-`true` ranks the mask `70`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 453: the subtree below the word `0110001000`. -/
public def chunk453 : Cert :=
    (leaf (double 4 (join 3 chain (double 1 chain))) chain)

/-- **Chunk 453 passes the certificate test** at its node (word length 10, masks 953 and
70); kernel-evaluated. -/
theorem chunk453_ok : ok 10 953 70 chunk453 = true := by decide +kernel

/-- The depth of chunk 453: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk453_depth : depth chunk453 = 0 := by decide +kernel

end Erdos1183.CertChunks
