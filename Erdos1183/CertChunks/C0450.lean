module

public import Erdos1183.CertCore

/-!
# Certificate chunk 450 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01011101` of word length 8: the colour-`false` ranks are the mask `69` and the
colour-`true` ranks the mask `186`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 450: the subtree below the word `01011101`. -/
public def chunk450 : Cert :=
    (leaf chain (join 1 chain (double 2 (double 2 chain))))

/-- **Chunk 450 passes the certificate test** at its node (word length 8, masks 69 and
186); kernel-evaluated. -/
theorem chunk450_ok : ok 8 69 186 chunk450 = true := by decide +kernel

/-- The depth of chunk 450: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk450_depth : depth chunk450 = 0 := by decide +kernel

end Erdos1183.CertChunks
