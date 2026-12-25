module

public import Erdos1183.CertCore

/-!
# Certificate chunk 375 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0101100100010` of word length 13: the colour-`false` ranks are the mask `5989` and the
colour-`true` ranks the mask `2202`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 375: the subtree below the word `0101100100010`. -/
public def chunk375 : Cert :=
    (leaf (join 2 chain (join 3 chain (join 1 chain (double 2 (double 2 chain))))) chain)

/-- **Chunk 375 passes the certificate test** at its node (word length 13, masks 5989 and
2202); kernel-evaluated. -/
theorem chunk375_ok : ok 13 5989 2202 chunk375 = true := by decide +kernel

/-- The depth of chunk 375: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk375_depth : depth chunk375 = 0 := by decide +kernel

end Erdos1183.CertChunks
