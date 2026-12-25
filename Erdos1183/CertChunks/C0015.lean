module

public import Erdos1183.CertCore

/-!
# Certificate chunk 15 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0010011010` of word length 10: the colour-`false` ranks are the mask `667` and the
colour-`true` ranks the mask `356`.  It has 3 leaves, 2 nodes and depth 2.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 15: the subtree below the word `0010011010`. -/
public def chunk15 : Cert :=
    (node (leaf (double 3 (join 1 chain (double 3 chain))) chain) (node
    (leaf (join 7 (double 3 chain) (double 2 chain)) (join 2 chain (join 3 chain (join 1 chain (double 2 chain)))))
    (leaf (join 7 (double 3 chain) chain) (join 2 chain (double 3 (double 3 chain))))))

/-- **Chunk 15 passes the certificate test** at its node (word length 10, masks 667 and
356); kernel-evaluated. -/
theorem chunk15_ok : ok 10 667 356 chunk15 = true := by decide +kernel

/-- The depth of chunk 15: the longest branch below the root of the chunk has 2 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk15_depth : depth chunk15 = 2 := by decide +kernel

end Erdos1183.CertChunks
