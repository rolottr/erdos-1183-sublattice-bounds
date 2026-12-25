module

public import Erdos1183.CertCore

/-!
# Certificate chunk 242 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0100010` of word length 7: the colour-`false` ranks are the mask `93` and the
colour-`true` ranks the mask `34`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 242: the subtree below the word `0100010`. -/
public def chunk242 : Cert :=
    (leaf (double 2 (double 2 chain)) chain)

/-- **Chunk 242 passes the certificate test** at its node (word length 7, masks 93 and
34); kernel-evaluated. -/
theorem chunk242_ok : ok 7 93 34 chunk242 = true := by decide +kernel

/-- The depth of chunk 242: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk242_depth : depth chunk242 = 0 := by decide +kernel

end Erdos1183.CertChunks
