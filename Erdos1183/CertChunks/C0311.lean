module

public import Erdos1183.CertCore

/-!
# Certificate chunk 311 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01001101110010111` of word length 17: the colour-`false` ranks are the mask `11341` and the
colour-`true` ranks the mask `119730`.  It has 10 leaves, 9 nodes and depth 5.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 311: the subtree below the word `01001101110010111`. -/
public def chunk311 : Cert :=
    (node (node (node (node
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 4 chain (double 1 (double 1 chain))))))))) (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 1 chain)))))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 4 chain (double 1 chain)))))))) (join 1 chain (double 4 (double 4 (join 3 chain (double 4 chain)))))))
    (node
    (leaf (join 2 chain (join 1 chain (double 7 chain))) (join 1 chain (join 3 chain (join 1 chain (double 7 (join 2 chain (join 2 (double 1 chain) chain)))))))
    (leaf (join 2 chain (join 1 chain (double 7 chain))) (join 1 chain (double 4 (double 4 (join 3 chain (double 4 chain))))))))
    (node (node (node
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 4 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (double 1 chain))))))))) (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 2 (double 2 chain)))))))))
    (leaf chain (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 (double 3 chain))))))))))
    (leaf chain (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 2 (double 2 (double 2 chain)))))))))))
    (node
    (leaf (join 2 chain (join 1 chain (double 3 (double 7 chain)))) (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 6 (double 2 (double 2 chain)) chain))))))))
    (leaf chain (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 2 (double 2 (double 2 chain)))))))))))))
    (leaf chain (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 1 (double 1 chain)))))))))))

/-- **Chunk 311 passes the certificate test** at its node (word length 17, masks 11341 and
119730); kernel-evaluated. -/
theorem chunk311_ok : ok 17 11341 119730 chunk311 = true := by decide +kernel

/-- The depth of chunk 311: the longest branch below the root of the chunk has 5 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk311_depth : depth chunk311 = 5 := by decide +kernel

end Erdos1183.CertChunks
