module

public import Erdos1183.CertCore

/-!
# Certificate chunk 572 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`011011101` of word length 9: the colour-`false` ranks are the mask `137` and the
colour-`true` ranks the mask `374`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 572: the subtree below the word `011011101`. -/
public def chunk572 : Cert :=
    (leaf chain (join 1 chain (join 1 chain (double 2 (double 2 chain)))))

/-- **Chunk 572 passes the certificate test** at its node (word length 9, masks 137 and
374); kernel-evaluated. -/
theorem chunk572_ok : ok 9 137 374 chunk572 = true := by decide +kernel

/-- The depth of chunk 572: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk572_depth : depth chunk572 = 0 := by decide +kernel

end Erdos1183.CertChunks
