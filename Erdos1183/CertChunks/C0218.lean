module

public import Erdos1183.CertCore

/-!
# Certificate chunk 218 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00111001010` of word length 11: the colour-`false` ranks are the mask `1379` and the
colour-`true` ranks the mask `668`.  It has 10 leaves, 9 nodes and depth 6.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 218: the subtree below the word `00111001010`. -/
public def chunk218 : Cert :=
    (node (node
    (leaf (join 1 chain (join 4 chain (join 1 chain (double 2 (double 2 chain))))) (join 2 chain (join 2 (double 1 chain) chain)))
    (node (node (node
    (leaf (double 5 (join 1 chain (join 4 chain (join 1 chain (double 2 chain))))) (join 2 chain (join 2 (double 1 chain) chain)))
    (leaf (join 13 (double 5 chain) chain) (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 chain)))))))
    (leaf (double 5 chain) (join 2 chain (join 2 (double 1 chain) (double 5 chain))))) (node (node
    (leaf (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) chain))) (node
    (leaf (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) chain)))
    (leaf (join 1 chain (join 4 chain (double 3 (double 3 chain)))) (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 3 chain))))))))
    (node
    (leaf (double 5 (double 5 chain)) (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (double 1 chain)))))))
    (leaf (join 1 chain (join 4 chain (join 1 chain (join 4 (double 2 chain) chain)))) (join 2 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (join 3 chain (double 1 (double 1 chain))))))))))))
    (leaf (join 1 chain (join 4 chain (join 1 chain (double 2 chain)))) (join 2 chain (join 2 (double 1 chain) (join 3 chain (double 2 chain))))))

/-- **Chunk 218 passes the certificate test** at its node (word length 11, masks 1379 and
668); kernel-evaluated. -/
theorem chunk218_ok : ok 11 1379 668 chunk218 = true := by decide +kernel

/-- The depth of chunk 218: the longest branch below the root of the chunk has 6 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk218_depth : depth chunk218 = 6 := by decide +kernel

end Erdos1183.CertChunks
