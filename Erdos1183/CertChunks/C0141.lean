module

public import Erdos1183.CertCore

/-!
# Certificate chunk 141 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00110001010` of word length 11: the colour-`false` ranks are the mask `1395` and the
colour-`true` ranks the mask `652`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 141: the subtree below the word `00110001010`. -/
public def chunk141 : Cert :=
    (leaf (join 1 chain (join 3 chain (double 2 (double 2 chain)))) chain)

/-- **Chunk 141 passes the certificate test** at its node (word length 11, masks 1395 and
652); kernel-evaluated. -/
theorem chunk141_ok : ok 11 1395 652 chunk141 = true := by decide +kernel

/-- The depth of chunk 141: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk141_depth : depth chunk141 = 0 := by decide +kernel

end Erdos1183.CertChunks
