module

public import Erdos1183.CertCore

/-!
# Certificate chunk 215 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001101111` of word length 9: the colour-`false` ranks are the mask `19` and the
colour-`true` ranks the mask `492`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 215: the subtree below the word `001101111`. -/
public def chunk215 : Cert :=
    (leaf chain (join 2 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))

/-- **Chunk 215 passes the certificate test** at its node (word length 9, masks 19 and
492); kernel-evaluated. -/
theorem chunk215_ok : ok 9 19 492 chunk215 = true := by decide +kernel

/-- The depth of chunk 215: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk215_depth : depth chunk215 = 0 := by decide +kernel

end Erdos1183.CertChunks
