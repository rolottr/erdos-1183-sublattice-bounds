module

public import Erdos1183.CertCore

/-!
# Certificate chunk 502 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01100110100010` of word length 14: the colour-`false` ranks are the mask `11929` and the
colour-`true` ranks the mask `4454`.  It has 7 leaves, 6 nodes and depth 4.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 502: the subtree below the word `01100110100010`. -/
public def chunk502 : Cert :=
    (node (node
    (leaf (join 3 chain (join 1 chain (join 3 chain (double 2 (double 2 (double 2 chain)))))) chain)
    (node (leaf (join 3 chain (join 1 chain (double 3 (double 3 (double 3 chain))))) chain) (node
    (leaf (join 3 chain (join 1 chain (double 3 (join 6 (double 3 chain) chain)))) chain)
    (leaf (join 3 chain (join 1 chain (join 3 chain (join 6 (double 2 (double 2 chain)) chain)))) (join 1 chain (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 3 chain (double 1 chain))))))))))))
    (node
    (leaf (join 3 chain (join 1 chain (join 3 chain (double 2 (double 2 (double 2 chain)))))) chain)
    (node (leaf (join 3 chain (join 1 chain (double 3 (double 3 (double 3 chain))))) chain)
    (leaf (join 3 chain (join 1 chain (join 3 chain (double 2 (double 2 chain))))) (join 1 chain (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (join 2 chain (double 1 chain))))))))))))

/-- **Chunk 502 passes the certificate test** at its node (word length 14, masks 11929 and
4454); kernel-evaluated. -/
theorem chunk502_ok : ok 14 11929 4454 chunk502 = true := by decide +kernel

/-- The depth of chunk 502: the longest branch below the root of the chunk has 4 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk502_depth : depth chunk502 = 4 := by decide +kernel

end Erdos1183.CertChunks
