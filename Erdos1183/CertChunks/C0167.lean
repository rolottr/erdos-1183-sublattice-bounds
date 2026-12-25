module

public import Erdos1183.CertCore

/-!
# Certificate chunk 167 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001100101111` of word length 12: the colour-`false` ranks are the mask `179` and the
colour-`true` ranks the mask `3916`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 167: the subtree below the word `001100101111`. -/
public def chunk167 : Cert :=
    (leaf chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 1 (double 1 chain)))))))

/-- **Chunk 167 passes the certificate test** at its node (word length 12, masks 179 and
3916); kernel-evaluated. -/
theorem chunk167_ok : ok 12 179 3916 chunk167 = true := by decide +kernel

/-- The depth of chunk 167: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk167_depth : depth chunk167 = 0 := by decide +kernel

end Erdos1183.CertChunks
