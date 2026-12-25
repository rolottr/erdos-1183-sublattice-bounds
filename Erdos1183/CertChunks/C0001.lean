module

public import Erdos1183.CertCore

/-!
# Certificate chunk 1 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`000` of word length 3: the colour-`false` ranks are the mask `7` and the
colour-`true` ranks the mask `0`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 1: the subtree below the word `000`. -/
public def chunk1 : Cert :=
    (leaf (double 1 chain) chain)

/-- **Chunk 1 passes the certificate test** at its node (word length 3, masks 7 and
0); kernel-evaluated. -/
theorem chunk1_ok : ok 3 7 0 chunk1 = true := by decide +kernel

/-- The depth of chunk 1: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk1_depth : depth chunk1 = 0 := by decide +kernel

end Erdos1183.CertChunks
