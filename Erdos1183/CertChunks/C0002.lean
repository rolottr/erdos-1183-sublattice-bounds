module

public import Erdos1183.CertCore

/-!
# Certificate chunk 2 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0010000` of word length 7: the colour-`false` ranks are the mask `123` and the
colour-`true` ranks the mask `4`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 2: the subtree below the word `0010000`. -/
public def chunk2 : Cert :=
    (leaf (join 1 chain (join 2 chain (double 1 (double 1 chain)))) chain)

/-- **Chunk 2 passes the certificate test** at its node (word length 7, masks 123 and
4); kernel-evaluated. -/
theorem chunk2_ok : ok 7 123 4 chunk2 = true := by decide +kernel

/-- The depth of chunk 2: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk2_depth : depth chunk2 = 0 := by decide +kernel

end Erdos1183.CertChunks
