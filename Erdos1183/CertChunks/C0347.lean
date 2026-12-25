module

public import Erdos1183.CertCore

/-!
# Certificate chunk 347 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01001111` of word length 8: the colour-`false` ranks are the mask `13` and the
colour-`true` ranks the mask `242`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 347: the subtree below the word `01001111`. -/
public def chunk347 : Cert :=
    (leaf chain (join 1 chain (join 3 chain (double 1 (double 1 chain)))))

/-- **Chunk 347 passes the certificate test** at its node (word length 8, masks 13 and
242); kernel-evaluated. -/
theorem chunk347_ok : ok 8 13 242 chunk347 = true := by decide +kernel

/-- The depth of chunk 347: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk347_depth : depth chunk347 = 0 := by decide +kernel

end Erdos1183.CertChunks
