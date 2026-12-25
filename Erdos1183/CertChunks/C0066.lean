module

public import Erdos1183.CertCore

/-!
# Certificate chunk 66 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0010100110` of word length 10: the colour-`false` ranks are the mask `619` and the
colour-`true` ranks the mask `404`.  It has 6 leaves, 5 nodes and depth 3.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 66: the subtree below the word `0010100110`. -/
public def chunk66 : Cert :=
    (node (node (leaf (join 9 (double 3 (double 3 chain)) (double 1 chain)) chain) (node
    (leaf (double 3 (double 3 (double 3 chain))) chain)
    (leaf (join 9 (double 3 (double 3 chain)) chain) (join 2 chain (join 2 chain (double 4 chain))))))
    (node (node (leaf (double 3 (double 3 (double 3 chain))) chain)
    (leaf (join 9 (double 3 (double 3 chain)) chain) (join 2 chain (join 2 chain (join 3 chain (join 1 chain (double 2 chain)))))))
    (leaf (double 3 (double 3 chain)) (join 2 chain (join 2 chain (double 3 chain))))))

/-- **Chunk 66 passes the certificate test** at its node (word length 10, masks 619 and
404); kernel-evaluated. -/
theorem chunk66_ok : ok 10 619 404 chunk66 = true := by decide +kernel

/-- The depth of chunk 66: the longest branch below the root of the chunk has 3 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk66_depth : depth chunk66 = 3 := by decide +kernel

end Erdos1183.CertChunks
