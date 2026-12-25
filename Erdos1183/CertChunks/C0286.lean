module

public import Erdos1183.CertCore

/-!
# Certificate chunk 286 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010011000101100` of word length 15: the colour-`false` ranks are the mask `26061` and the
colour-`true` ranks the mask `6706`.  It has 68 leaves, 67 nodes and depth 19.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 286: the subtree below the word `010011000101100`. -/
public def chunk286 : Cert :=
    (node (leaf (double 7 (join 6 (double 3 chain) (double 1 chain))) chain) (node (node (node
    (leaf (join 2 chain (double 4 (double 4 (double 4 chain)))) chain)
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (double 3 (join 6 (double 3 chain) chain)))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (double 3 (double 3 chain))))))))
    (node (leaf (join 2 chain (double 4 (double 4 (double 4 chain)))) chain) (node
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (double 3 (double 3 (double 3 chain))))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (double 3 (double 3 chain)))))))
    (node (node (node (node
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (double 1 (double 1 chain)))))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain))))))
    (node (node (node
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (double 4 (join 4 chain (double 1 chain)))))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain))))))
    (node (node
    (leaf (double 7 (double 7 (double 7 chain))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain))))))
    (node (node
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (double 5 (join 4 chain (join 4 (double 2 chain) chain)))))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 (double 1 chain) (join 2 chain (join 1 chain (double 2 chain)))))))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (join 1 chain (join 4 chain (join 3 chain (double 2 chain)))))))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 1 chain (double 3 chain)))))))) (join 1 chain (join 3 chain (join 1 chain (double 6 (double 6 (double 6 chain)))))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 (double 1 chain) chain))))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (double 4 (double 4 (double 4 chain)))))))))))
    (node
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (double 2 (double 2 chain)))))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 (double 1 chain) chain))))))) (join 1 chain (join 3 chain (double 1 (double 7 (double 7 chain))))))))
    (node (node (node
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (double 5 (join 4 chain (double 1 chain)))))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 (double 1 chain) chain))))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (double 4 (double 4 (double 4 chain))))))))))
    (node (node
    (leaf (double 7 (double 7 (double 7 chain))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain))))))
    (node
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 (double 1 chain) (join 3 chain (double 2 chain))))))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (join 1 chain (join 4 chain (join 1 chain (double 2 chain))))))))))
    (node (node (node (node
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (double 1 (double 1 chain)))))))))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (join 1 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain))))))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (double 1 chain))))))))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (double 5 (double 5 chain)))))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 (double 1 chain) chain))))))) (join 1 chain (double 14 (join 3 chain (join 1 chain (join 4 chain (double 3 (double 3 chain)))))))))
    (node
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 (double 1 chain) (double 5 chain)))))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (double 5 chain)))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 (double 1 chain) chain))))))) (join 1 chain (double 14 (join 3 chain (join 1 chain (join 4 chain (double 3 (double 3 chain))))))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 (double 1 chain) chain))))))) (join 1 chain (join 3 chain (join 1 chain (double 6 (double 6 (double 6 chain))))))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 2 (double 1 chain) chain))))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (double 4 (double 4 (double 4 chain)))))))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (double 1 chain))))))) (join 1 chain (join 3 chain (join 1 chain (double 6 (join 4 chain (join 2 chain (join 1 chain (join 5 chain (double 1 chain)))))))))))))
    (node (node (node
    (leaf (join 23 (double 7 (join 6 (double 3 chain) chain)) (double 1 chain)) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain))))))
    (leaf (join 23 (double 7 (join 6 (double 3 chain) chain)) chain) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (join 1 chain (double 3 chain)))))))))
    (node (node (node
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 1 chain (double 2 (double 2 chain))))))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain))))))
    (node (node (node
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (double 5 (join 4 chain (join 1 chain (double 2 chain))))))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain))))))
    (leaf (join 23 (double 7 (join 6 (double 3 chain) chain)) (double 3 chain)) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (join 1 chain (join 3 chain (join 2 chain (double 3 chain)))))))))))
    (node
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (double 5 (join 4 chain (join 1 chain (double 2 chain))))))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 5 (double 5 chain)))))))))
    (node (node
    (leaf (double 6 (join 2 chain (double 6 (double 6 (double 6 chain))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 17 (double 5 (double 5 chain)) chain))))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (double 5 chain)))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 5 (double 5 chain))))))))))
    (node
    (leaf (double 6 (join 2 chain (double 6 (double 6 (double 6 chain))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 17 (double 5 (double 5 chain)) (double 1 chain)))))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 17 (double 5 (double 5 chain)) (double 1 (double 1 chain))))))))))))))
    (node (node (node (node
    (leaf (double 6 (join 2 chain (double 6 (double 6 (double 6 chain))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 9 (double 3 (double 3 chain)) (double 1 chain)))))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))))
    (node
    (leaf (double 6 (join 2 chain (double 6 (double 6 (double 6 chain))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 9 (double 3 (double 3 chain)) chain))))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain))))))))))))
    (node (node
    (leaf (double 6 (join 2 chain (double 6 (double 6 (double 6 chain))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain))))))
    (leaf (double 6 (join 2 chain (join 18 (double 6 (double 6 chain)) chain))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))))
    (node
    (leaf (double 6 (join 2 chain (double 6 (double 6 (double 6 chain))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (join 1 chain (join 3 chain (join 2 chain (double 3 chain))))))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (double 3 (double 3 chain)))))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 5 (double 5 (double 5 chain)))))))))))))
    (node
    (leaf (double 10 (double 10 (join 6 (double 3 chain) chain))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (join 1 chain (join 3 chain (join 2 chain (join 3 chain (double 1 chain)))))))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (join 1 chain (join 3 chain (join 2 chain (join 3 chain (double 1 (double 1 chain))))))))))))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 1 chain (double 2 chain)))))))) (join 1 chain (join 3 chain (double 7 (join 1 chain (join 6 chain (join 1 chain (join 3 chain (double 2 chain))))))))))
    (node
    (leaf (double 6 (join 2 chain (double 6 (double 6 chain)))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain))))))
    (leaf (double 7 (join 6 (double 3 chain) chain)) (join 1 chain (join 3 chain (double 7 (join 1 chain (join 6 chain (join 1 chain (join 3 chain (join 2 chain (double 1 chain)))))))))))))
    (node (node (node (node
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 1 chain (join 3 chain (double 1 (double 1 chain)))))))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (join 4 chain (join 1 chain (join 3 chain (double 1 chain))))))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (double 4 (double 4 (double 4 chain))))))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) (double 4 chain)))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (double 3 (join 6 (double 3 chain) (double 4 chain)))))))))
    (node
    (leaf (double 6 (join 2 chain (double 6 (double 6 chain)))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain))))))
    (node
    (leaf (double 7 (join 6 (double 3 chain) (double 7 chain))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (join 1 chain (double 3 chain))))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) chain))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (double 4 (double 4 chain)))))))))))
    (node (node
    (leaf (double 6 (join 2 chain (double 6 (double 6 chain)))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (join 1 chain (join 3 chain (double 1 chain)))))))))
    (node
    (leaf (double 7 (join 6 (double 3 chain) (double 7 chain))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (join 1 chain (join 3 chain (join 2 (double 1 chain) chain)))))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) chain))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (double 4 (double 4 chain))))))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) chain))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) (join 1 chain (join 3 chain (double 1 (double 1 chain))))))))))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (join 9 (double 3 (double 3 chain)) chain))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (double 3 (double 3 (double 3 chain)))))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (double 3 (double 3 chain)))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 1 (double 1 chain)))))))))))))))
    (node (node (leaf (join 2 chain (double 4 (double 4 (double 4 chain)))) chain) (node (node
    (leaf (double 3 (double 3 (double 7 chain))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (double 3 (double 3 chain)))))))
    (node
    (leaf (join 2 chain (double 4 (join 1 chain (double 7 chain)))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 9 (double 3 (double 3 chain)) chain))))))
    (leaf (join 17 (double 3 (double 7 chain)) chain) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (double 3 (double 3 (double 3 chain))))))))))
    (leaf (double 3 (double 7 chain)) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (double 3 (join 6 (double 3 chain) chain)))))))))
    (node
    (leaf (join 2 chain (double 4 (double 4 (double 4 chain)))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (double 1 chain)))))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) chain)))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 3 chain (double 1 (double 1 chain))))))))))))))

/-- **Chunk 286 passes the certificate test** at its node (word length 15, masks 26061 and
6706); kernel-evaluated. -/
theorem chunk286_ok : ok 15 26061 6706 chunk286 = true := by decide +kernel

/-- The depth of chunk 286: the longest branch below the root of the chunk has 19 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk286_depth : depth chunk286 = 19 := by decide +kernel

end Erdos1183.CertChunks
