module

public import Erdos1183.CertCore

/-!
# Certificate chunk 130 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0011000100100` of word length 13: the colour-`false` ranks are the mask `7027` and the
colour-`true` ranks the mask `1164`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 130: the subtree below the word `0011000100100`. -/
public def chunk130 : Cert :=
    (leaf (join 1 chain (join 3 chain (double 1 (join 1 chain (double 3 chain))))) chain)

/-- **Chunk 130 passes the certificate test** at its node (word length 13, masks 7027 and
1164); kernel-evaluated. -/
theorem chunk130_ok : ok 13 7027 1164 chunk130 = true := by decide +kernel

/-- The depth of chunk 130: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk130_depth : depth chunk130 = 0 := by decide +kernel

end Erdos1183.CertChunks
