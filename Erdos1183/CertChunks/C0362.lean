module

public import Erdos1183.CertCore

/-!
# Certificate chunk 362 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0101100010010110` of word length 16: the colour-`false` ranks are the mask `38629` and the
colour-`true` ranks the mask `26906`.  It has 3 leaves, 2 nodes and depth 2.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 362: the subtree below the word `0101100010010110`. -/
public def chunk362 : Cert :=
    (node (node (leaf (double 2 (double 5 (double 5 chain))) chain)
    (leaf (join 15 (double 5 (double 5 chain)) chain) (join 1 chain (join 2 chain (join 1 chain (join 4 chain (double 3 (double 3 chain))))))))
    (leaf (double 5 (double 5 chain)) (join 1 chain (join 2 chain (join 1 chain (join 4 chain (double 3 chain)))))))

/-- **Chunk 362 passes the certificate test** at its node (word length 16, masks 38629 and
26906); kernel-evaluated. -/
theorem chunk362_ok : ok 16 38629 26906 chunk362 = true := by decide +kernel

/-- The depth of chunk 362: the longest branch below the root of the chunk has 2 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk362_depth : depth chunk362 = 2 := by decide +kernel

end Erdos1183.CertChunks
