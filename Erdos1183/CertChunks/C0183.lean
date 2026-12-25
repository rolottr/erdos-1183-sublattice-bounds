module

public import Erdos1183.CertCore

/-!
# Certificate chunk 183 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00110100100010` of word length 14: the colour-`false` ranks are the mask `11987` and the
colour-`true` ranks the mask `4396`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 183: the subtree below the word `00110100100010`. -/
public def chunk183 : Cert :=
    (leaf (join 1 chain (double 3 (double 3 (double 3 chain)))) chain)

/-- **Chunk 183 passes the certificate test** at its node (word length 14, masks 11987 and
4396); kernel-evaluated. -/
theorem chunk183_ok : ok 14 11987 4396 chunk183 = true := by decide +kernel

/-- The depth of chunk 183: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk183_depth : depth chunk183 = 0 := by decide +kernel

end Erdos1183.CertChunks
