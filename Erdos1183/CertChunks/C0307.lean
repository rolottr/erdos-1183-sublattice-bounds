module

public import Erdos1183.CertCore

/-!
# Certificate chunk 307 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010011011100100` of word length 15: the colour-`false` ranks are the mask `27725` and the
colour-`true` ranks the mask `5042`.  It has 6 leaves, 5 nodes and depth 4.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 307: the subtree below the word `010011011100100`. -/
public def chunk307 : Cert :=
    (node (node
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 4 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))) (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))
    (leaf (join 2 chain (double 4 (join 8 (double 4 chain) chain))) (join 1 chain (double 4 (double 4 chain)))))
    (node (node
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 4 chain (double 1 (double 3 chain)))))) (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 chain)))))))
    (node
    (leaf (join 2 chain (double 4 (double 4 (double 4 chain)))) (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 6 (double 3 chain) chain)))))))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 4 chain (double 3 chain))))) (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (double 3 (double 3 chain))))))))))
    (leaf (join 2 chain (double 4 (double 4 chain))) (join 1 chain (double 4 (double 4 chain))))))

/-- **Chunk 307 passes the certificate test** at its node (word length 15, masks 27725 and
5042); kernel-evaluated. -/
theorem chunk307_ok : ok 15 27725 5042 chunk307 = true := by decide +kernel

/-- The depth of chunk 307: the longest branch below the root of the chunk has 4 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk307_depth : depth chunk307 = 4 := by decide +kernel

end Erdos1183.CertChunks
