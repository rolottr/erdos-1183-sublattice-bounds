module

public import Erdos1183.CertCore

/-!
# Certificate chunk 39 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0010011101001001` of word length 16: the colour-`false` ranks are the mask `27931` and the
colour-`true` ranks the mask `37604`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 39: the subtree below the word `0010011101001001`. -/
public def chunk39 : Cert :=
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (double 3 chain))))) (join 2 chain (join 3 chain (join 1 chain (double 3 (double 3 chain))))))

/-- **Chunk 39 passes the certificate test** at its node (word length 16, masks 27931 and
37604); kernel-evaluated. -/
theorem chunk39_ok : ok 16 27931 37604 chunk39 = true := by decide +kernel

/-- The depth of chunk 39: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk39_depth : depth chunk39 = 0 := by decide +kernel

end Erdos1183.CertChunks
