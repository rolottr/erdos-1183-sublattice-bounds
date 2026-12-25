module

public import Erdos1183.CertCore

/-!
# Certificate chunk 126 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001011101` of word length 9: the colour-`false` ranks are the mask `139` and the
colour-`true` ranks the mask `372`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 126: the subtree below the word `001011101`. -/
public def chunk126 : Cert :=
    (leaf chain (join 2 chain (double 2 (double 2 chain))))

/-- **Chunk 126 passes the certificate test** at its node (word length 9, masks 139 and
372); kernel-evaluated. -/
theorem chunk126_ok : ok 9 139 372 chunk126 = true := by decide +kernel

/-- The depth of chunk 126: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk126_depth : depth chunk126 = 0 := by decide +kernel

end Erdos1183.CertChunks
