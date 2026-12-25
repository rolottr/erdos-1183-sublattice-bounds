module

public import Erdos1183.CertCore

/-!
# Certificate chunk 336 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0100111011010000` of word length 16: the colour-`false` ranks are the mask `62605` and the
colour-`true` ranks the mask `2930`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 336: the subtree below the word `0100111011010000`. -/
public def chunk336 : Cert :=
    (leaf (join 2 chain (join 1 chain (join 4 chain (join 3 chain (join 2 chain (double 1 (double 1 chain))))))) (join 1 chain (join 3 chain (join 1 chain (double 3 chain)))))

/-- **Chunk 336 passes the certificate test** at its node (word length 16, masks 62605 and
2930); kernel-evaluated. -/
theorem chunk336_ok : ok 16 62605 2930 chunk336 = true := by decide +kernel

/-- The depth of chunk 336: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk336_depth : depth chunk336 = 0 := by decide +kernel

end Erdos1183.CertChunks
