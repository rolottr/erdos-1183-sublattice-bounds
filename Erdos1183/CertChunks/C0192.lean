module

public import Erdos1183.CertCore

/-!
# Certificate chunk 192 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001101001110101` of word length 15: the colour-`false` ranks are the mask `10451` and the
colour-`true` ranks the mask `22316`.  It has 3 leaves, 2 nodes and depth 2.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 192: the subtree below the word `001101001110101`. -/
public def chunk192 : Cert :=
    (node
    (leaf (join 1 chain (join 3 chain (join 2 chain (join 1 chain (join 4 chain (double 2 chain)))))) (join 2 chain (join 1 chain (join 2 chain (join 3 chain (double 2 (double 2 chain)))))))
    (node
    (leaf (join 1 chain (double 5 (double 5 chain))) (join 2 chain (join 1 chain (join 2 chain (join 3 chain (join 6 (double 2 (double 2 chain)) chain))))))
    (leaf chain (join 2 chain (join 1 chain (join 2 chain (join 3 chain (double 2 (double 2 (double 2 chain))))))))))

/-- **Chunk 192 passes the certificate test** at its node (word length 15, masks 10451 and
22316); kernel-evaluated. -/
theorem chunk192_ok : ok 15 10451 22316 chunk192 = true := by decide +kernel

/-- The depth of chunk 192: the longest branch below the root of the chunk has 2 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk192_depth : depth chunk192 = 2 := by decide +kernel

end Erdos1183.CertChunks
