module

public import Erdos1183.CertCore

/-!
# Certificate chunk 16 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00100110110` of word length 11: the colour-`false` ranks are the mask `1179` and the
colour-`true` ranks the mask `868`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 16: the subtree below the word `00100110110`. -/
public def chunk16 : Cert :=
    (leaf (double 3 (join 1 chain (double 3 chain))) (join 2 chain (double 3 chain)))

/-- **Chunk 16 passes the certificate test** at its node (word length 11, masks 1179 and
868); kernel-evaluated. -/
theorem chunk16_ok : ok 11 1179 868 chunk16 = true := by decide +kernel

/-- The depth of chunk 16: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk16_depth : depth chunk16 = 0 := by decide +kernel

end Erdos1183.CertChunks
