module

public import Erdos1183.CertCore

/-!
# Certificate chunk 239 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001110111` of word length 9: the colour-`false` ranks are the mask `35` and the
colour-`true` ranks the mask `476`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 239: the subtree below the word `001110111`. -/
public def chunk239 : Cert :=
    (leaf chain (join 2 chain (join 2 (double 1 chain) (join 2 chain (double 1 chain)))))

/-- **Chunk 239 passes the certificate test** at its node (word length 9, masks 35 and
476); kernel-evaluated. -/
theorem chunk239_ok : ok 9 35 476 chunk239 = true := by decide +kernel

/-- The depth of chunk 239: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk239_depth : depth chunk239 = 0 := by decide +kernel

end Erdos1183.CertChunks
