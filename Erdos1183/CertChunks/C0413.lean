module

public import Erdos1183.CertCore

/-!
# Certificate chunk 413 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01011001110101` of word length 14: the colour-`false` ranks are the mask `5221` and the
colour-`true` ranks the mask `11162`.  It has 3 leaves, 2 nodes and depth 2.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 413: the subtree below the word `01011001110101`. -/
public def chunk413 : Cert :=
    (node
    (leaf (join 2 chain (double 4 (double 4 chain))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (double 2 (double 2 chain)))))))
    (node
    (leaf (double 5 (double 5 chain)) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) chain))))))
    (leaf chain (join 1 chain (join 2 chain (join 1 chain (join 3 chain (double 2 (double 2 (double 2 chain))))))))))

/-- **Chunk 413 passes the certificate test** at its node (word length 14, masks 5221 and
11162); kernel-evaluated. -/
theorem chunk413_ok : ok 14 5221 11162 chunk413 = true := by decide +kernel

/-- The depth of chunk 413: the longest branch below the root of the chunk has 2 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk413_depth : depth chunk413 = 2 := by decide +kernel

end Erdos1183.CertChunks
