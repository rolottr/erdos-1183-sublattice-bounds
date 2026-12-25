module

public import Erdos1183.CertCore

/-!
# Certificate chunk 44 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00100111011010000` of word length 17: the colour-`false` ranks are the mask `125211` and the
colour-`true` ranks the mask `5860`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 44: the subtree below the word `00100111011010000`. -/
public def chunk44 : Cert :=
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 3 chain (join 2 chain (double 1 (double 1 chain)))))))) (join 2 chain (join 3 chain (join 1 chain (double 3 chain)))))

/-- **Chunk 44 passes the certificate test** at its node (word length 17, masks 125211 and
5860); kernel-evaluated. -/
theorem chunk44_ok : ok 17 125211 5860 chunk44 = true := by decide +kernel

/-- The depth of chunk 44: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk44_depth : depth chunk44 = 0 := by decide +kernel

end Erdos1183.CertChunks
