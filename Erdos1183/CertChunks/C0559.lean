module

public import Erdos1183.CertCore

/-!
# Certificate chunk 559 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01101001111` of word length 11: the colour-`false` ranks are the mask `105` and the
colour-`true` ranks the mask `1942`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 559: the subtree below the word `01101001111`. -/
public def chunk559 : Cert :=
    (leaf chain (join 1 chain (join 1 chain (join 2 chain (join 3 chain (double 1 (double 1 chain)))))))

/-- **Chunk 559 passes the certificate test** at its node (word length 11, masks 105 and
1942); kernel-evaluated. -/
theorem chunk559_ok : ok 11 105 1942 chunk559 = true := by decide +kernel

/-- The depth of chunk 559: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk559_depth : depth chunk559 = 0 := by decide +kernel

end Erdos1183.CertChunks
