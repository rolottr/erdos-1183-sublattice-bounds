module

public import Erdos1183.CertCore

/-!
# Certificate chunk 75 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0010110001001010` of word length 16: the colour-`false` ranks are the mask `44491` and the
colour-`true` ranks the mask `21044`.  It has 2 leaves, 1 nodes and depth 1.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 75: the subtree below the word `0010110001001010`. -/
public def chunk75 : Cert :=
    (node
    (leaf (join 1 chain (double 5 (join 2 chain (join 3 chain (join 4 (double 2 chain) chain))))) chain)
    (leaf (join 1 chain (double 2 (double 5 chain))) (join 2 chain (join 2 chain (join 1 chain (join 4 chain (join 3 chain (double 2 chain))))))))

/-- **Chunk 75 passes the certificate test** at its node (word length 16, masks 44491 and
21044); kernel-evaluated. -/
theorem chunk75_ok : ok 16 44491 21044 chunk75 = true := by decide +kernel

/-- The depth of chunk 75: the longest branch below the root of the chunk has 1 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk75_depth : depth chunk75 = 1 := by decide +kernel

end Erdos1183.CertChunks
