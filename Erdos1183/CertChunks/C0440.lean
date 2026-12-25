module

public import Erdos1183.CertCore

/-!
# Certificate chunk 440 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0101101110001100` of word length 16: the colour-`false` ranks are the mask `52773` and the
colour-`true` ranks the mask `12762`.  It has 10 leaves, 9 nodes and depth 5.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 440: the subtree below the word `0101101110001100`. -/
public def chunk440 : Cert :=
    (node
    (leaf (join 2 chain (join 3 chain (double 5 (join 4 chain (double 1 chain))))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (node (node (node (node
    (leaf (join 2 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))) (join 1 chain (join 2 chain (double 4 (join 1 chain (double 4 chain))))))
    (leaf (join 2 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (join 2 chain (double 1 chain)))))))) (join 1 chain (join 2 chain (double 4 (join 1 chain (double 4 (double 4 chain))))))))
    (node
    (leaf (double 5 (double 5 (double 5 chain))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 1 chain (double 3 chain)))))))))
    (leaf (join 2 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) (double 3 chain))))) (join 1 chain (join 2 chain (double 4 (join 1 chain (double 4 (double 4 chain)))))))))
    (node (node
    (leaf (double 5 (double 5 chain)) (join 1 chain (join 2 chain (join 13 (double 4 (join 1 chain (double 4 chain))) chain))))
    (leaf (join 2 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 1 chain (double 2 chain))))))) (join 1 chain (join 2 chain (double 4 (join 1 chain (double 4 (double 4 chain))))))))
    (node
    (leaf (double 5 (double 5 (double 5 chain))) (join 1 chain (join 2 chain (join 13 (double 4 (join 1 chain (double 4 chain))) chain))))
    (leaf (join 2 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))) (join 1 chain (join 2 chain (double 4 (join 1 chain (double 4 (double 4 chain))))))))))
    (leaf (join 2 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))) (join 1 chain (join 2 chain (double 4 (join 1 chain (join 8 (double 4 chain) chain))))))))

/-- **Chunk 440 passes the certificate test** at its node (word length 16, masks 52773 and
12762); kernel-evaluated. -/
theorem chunk440_ok : ok 16 52773 12762 chunk440 = true := by decide +kernel

/-- The depth of chunk 440: the longest branch below the root of the chunk has 5 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk440_depth : depth chunk440 = 5 := by decide +kernel

end Erdos1183.CertChunks
