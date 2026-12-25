module

public import Erdos1183.CertCore

/-!
# Certificate chunk 383 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01011001000111001011101` of word length 23: the colour-`false` ranks are the mask `2279269` and the
colour-`true` ranks the mask `6109338`.  It has 7 leaves, 6 nodes and depth 4.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 383: the subtree below the word `01011001000111001011101`. -/
public def chunk383 : Cert :=
    (node (node (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (double 1 chain))))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (double 2 (double 2 chain))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) (double 3 (double 3 (double 3 chain)))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (double 2 (double 2 (double 2 chain))))))))))))
    (node (node (node
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (join 2 chain (join 4 chain (join 3 chain (double 1 chain))))))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 6 (double 2 (double 2 chain)) chain)))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) (double 3 (join 6 (double 3 chain) chain))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) (double 3 (double 3 (double 3 chain)))))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (double 2 (double 2 (double 2 chain)))))))))))))

/-- **Chunk 383 passes the certificate test** at its node (word length 23, masks 2279269 and
6109338); kernel-evaluated. -/
theorem chunk383_ok : ok 23 2279269 6109338 chunk383 = true := by decide +kernel

/-- The depth of chunk 383: the longest branch below the root of the chunk has 4 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk383_depth : depth chunk383 = 4 := by decide +kernel

end Erdos1183.CertChunks
