module

public import Erdos1183.CertCore

/-!
# Certificate chunk 499 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01100101111` of word length 11: the colour-`false` ranks are the mask `89` and the
colour-`true` ranks the mask `1958`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 499: the subtree below the word `01100101111`. -/
public def chunk499 : Cert :=
    (leaf chain (join 1 chain (join 1 chain (join 3 chain (join 2 chain (double 1 (double 1 chain)))))))

/-- **Chunk 499 passes the certificate test** at its node (word length 11, masks 89 and
1958); kernel-evaluated. -/
theorem chunk499_ok : ok 11 89 1958 chunk499 = true := by decide +kernel

/-- The depth of chunk 499: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk499_depth : depth chunk499 = 0 := by decide +kernel

end Erdos1183.CertChunks
