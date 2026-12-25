module

public import Erdos1183.CertCore

/-!
# Certificate chunk 337 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01001110110100010` of word length 17: the colour-`false` ranks are the mask `95373` and the
colour-`true` ranks the mask `35698`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 337: the subtree below the word `01001110110100010`. -/
public def chunk337 : Cert :=
    (leaf (join 2 chain (join 1 chain (join 4 chain (join 3 chain (double 2 (double 2 chain)))))) (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) chain)))))

/-- **Chunk 337 passes the certificate test** at its node (word length 17, masks 95373 and
35698); kernel-evaluated. -/
theorem chunk337_ok : ok 17 95373 35698 chunk337 = true := by decide +kernel

/-- The depth of chunk 337: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk337_depth : depth chunk337 = 0 := by decide +kernel

end Erdos1183.CertChunks
