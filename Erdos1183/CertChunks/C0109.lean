module

public import Erdos1183.CertCore

/-!
# Certificate chunk 109 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00101101110000` of word length 14: the colour-`false` ranks are the mask `15435` and the
colour-`true` ranks the mask `948`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 109: the subtree below the word `00101101110000`. -/
public def chunk109 : Cert :=
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 4 chain (double 1 (double 1 chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 2 chain (double 1 chain))))))

/-- **Chunk 109 passes the certificate test** at its node (word length 14, masks 15435 and
948); kernel-evaluated. -/
theorem chunk109_ok : ok 14 15435 948 chunk109 = true := by decide +kernel

/-- The depth of chunk 109: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk109_depth : depth chunk109 = 0 := by decide +kernel

end Erdos1183.CertChunks
