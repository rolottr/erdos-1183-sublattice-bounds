module

public import Erdos1183.CertCore

/-!
# Certificate chunk 90 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0010110010` of word length 10: the colour-`false` ranks are the mask `715` and the
colour-`true` ranks the mask `308`.  It has 4 leaves, 3 nodes and depth 3.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 90: the subtree below the word `0010110010`. -/
public def chunk90 : Cert :=
    (node (leaf (double 3 (join 6 (double 3 chain) chain)) chain) (node (node
    (leaf (double 3 (double 3 (double 3 chain))) chain)
    (leaf (join 9 (double 3 (double 3 chain)) chain) (join 2 chain (join 2 chain (join 1 chain (join 3 chain (double 2 chain)))))))
    (leaf (double 3 (double 3 chain)) (join 2 chain (double 3 (double 3 chain))))))

/-- **Chunk 90 passes the certificate test** at its node (word length 10, masks 715 and
308); kernel-evaluated. -/
theorem chunk90_ok : ok 10 715 308 chunk90 = true := by decide +kernel

/-- The depth of chunk 90: the longest branch below the root of the chunk has 3 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk90_depth : depth chunk90 = 3 := by decide +kernel

end Erdos1183.CertChunks
