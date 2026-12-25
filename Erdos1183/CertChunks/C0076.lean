module

public import Erdos1183.CertCore

/-!
# Certificate chunk 76 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00101100010010110` of word length 17: the colour-`false` ranks are the mask `77259` and the
colour-`true` ranks the mask `53812`.  It has 3 leaves, 2 nodes and depth 2.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 76: the subtree below the word `00101100010010110`. -/
public def chunk76 : Cert :=
    (node (node (leaf (join 1 chain (double 2 (double 5 (double 5 chain)))) chain)
    (leaf (join 1 chain (join 15 (double 5 (double 5 chain)) chain)) (join 2 chain (join 2 chain (join 1 chain (join 4 chain (double 3 (double 3 chain))))))))
    (leaf (join 1 chain (double 5 (double 5 chain))) (join 2 chain (join 2 chain (join 1 chain (join 4 chain (double 3 chain)))))))

/-- **Chunk 76 passes the certificate test** at its node (word length 17, masks 77259 and
53812); kernel-evaluated. -/
theorem chunk76_ok : ok 17 77259 53812 chunk76 = true := by decide +kernel

/-- The depth of chunk 76: the longest branch below the root of the chunk has 2 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk76_depth : depth chunk76 = 2 := by decide +kernel

end Erdos1183.CertChunks
