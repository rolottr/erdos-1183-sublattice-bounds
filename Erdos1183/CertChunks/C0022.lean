module

public import Erdos1183.CertCore

/-!
# Certificate chunk 22 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001001110001000` of word length 15: the colour-`false` ranks are the mask `30491` and the
colour-`true` ranks the mask `2276`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 22: the subtree below the word `001001110001000`. -/
public def chunk22 : Cert :=
    (leaf (double 4 (join 8 (double 4 chain) (double 1 chain))) (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))

/-- **Chunk 22 passes the certificate test** at its node (word length 15, masks 30491 and
2276); kernel-evaluated. -/
theorem chunk22_ok : ok 15 30491 2276 chunk22 = true := by decide +kernel

/-- The depth of chunk 22: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk22_depth : depth chunk22 = 0 := by decide +kernel

end Erdos1183.CertChunks
