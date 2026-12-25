module

public import Erdos1183.CertCore

/-!
# Certificate chunk 210 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0011011100100` of word length 13: the colour-`false` ranks are the mask `6931` and the
colour-`true` ranks the mask `1260`.  It has 9 leaves, 8 nodes and depth 4.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 210: the subtree below the word `0011011100100`. -/
public def chunk210 : Cert :=
    (node (node
    (leaf (join 1 chain (join 3 chain (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))) (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))
    (node
    (leaf (join 1 chain (join 3 chain (join 4 chain (join 1 chain (double 2 (double 2 chain)))))) (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))
    (node
    (leaf (double 4 (double 4 (double 4 chain))) (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain)))))
    (leaf (double 4 (join 8 (double 4 chain) chain)) (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 4 chain (double 1 chain)))))))))))
    (node (node
    (leaf (join 1 chain (join 3 chain (join 4 chain (double 1 (double 3 chain))))) (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain))))))
    (node
    (leaf (double 4 (double 4 (double 4 chain))) (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 6 (double 3 chain) chain))))))
    (leaf (join 1 chain (join 3 chain (join 4 chain (double 3 chain)))) (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain)))))))))
    (node
    (leaf (double 4 (join 8 (double 4 chain) chain)) (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 6 (double 3 chain) chain))))))
    (leaf (double 4 (double 4 chain)) (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 6 (double 3 chain) (double 1 chain))))))))))

/-- **Chunk 210 passes the certificate test** at its node (word length 13, masks 6931 and
1260); kernel-evaluated. -/
theorem chunk210_ok : ok 13 6931 1260 chunk210 = true := by decide +kernel

/-- The depth of chunk 210: the longest branch below the root of the chunk has 4 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk210_depth : depth chunk210 = 4 := by decide +kernel

end Erdos1183.CertChunks
