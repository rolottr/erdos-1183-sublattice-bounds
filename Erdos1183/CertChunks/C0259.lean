module

public import Erdos1183.CertCore

/-!
# Certificate chunk 259 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0100101110000` of word length 13: the colour-`false` ranks are the mask `7725` and the
colour-`true` ranks the mask `466`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 259: the subtree below the word `0100101110000`. -/
public def chunk259 : Cert :=
    (leaf (join 2 chain (join 1 chain (join 2 chain (join 4 chain (double 1 (double 1 chain)))))) (join 1 chain (join 3 chain (join 2 chain (double 1 chain)))))

/-- **Chunk 259 passes the certificate test** at its node (word length 13, masks 7725 and
466); kernel-evaluated. -/
theorem chunk259_ok : ok 13 7725 466 chunk259 = true := by decide +kernel

/-- The depth of chunk 259: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk259_depth : depth chunk259 = 0 := by decide +kernel

end Erdos1183.CertChunks
