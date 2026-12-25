module

public import Erdos1183.CertCore

/-!
# Certificate chunk 574 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0111` of word length 4: the colour-`false` ranks are the mask `1` and the
colour-`true` ranks the mask `14`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 574: the subtree below the word `0111`. -/
public def chunk574 : Cert :=
    (leaf chain (join 1 chain (double 1 chain)))

/-- **Chunk 574 passes the certificate test** at its node (word length 4, masks 1 and
14); kernel-evaluated. -/
theorem chunk574_ok : ok 4 1 14 chunk574 = true := by decide +kernel

/-- The depth of chunk 574: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk574_depth : depth chunk574 = 0 := by decide +kernel

end Erdos1183.CertChunks
