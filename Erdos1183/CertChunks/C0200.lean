module

public import Erdos1183.CertCore

/-!
# Certificate chunk 200 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00110110000` of word length 11: the colour-`false` ranks are the mask `1939` and the
colour-`true` ranks the mask `108`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 200: the subtree below the word `00110110000`. -/
public def chunk200 : Cert :=
    (leaf (join 1 chain (join 6 (double 3 chain) (double 1 (double 1 chain)))) chain)

/-- **Chunk 200 passes the certificate test** at its node (word length 11, masks 1939 and
108); kernel-evaluated. -/
theorem chunk200_ok : ok 11 1939 108 chunk200 = true := by decide +kernel

/-- The depth of chunk 200: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk200_depth : depth chunk200 = 0 := by decide +kernel

end Erdos1183.CertChunks
