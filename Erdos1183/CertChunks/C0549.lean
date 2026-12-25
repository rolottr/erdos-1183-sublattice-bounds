module

public import Erdos1183.CertCore

/-!
# Certificate chunk 549 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`011010001111` of word length 12: the colour-`false` ranks are the mask `233` and the
colour-`true` ranks the mask `3862`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 549: the subtree below the word `011010001111`. -/
public def chunk549 : Cert :=
    (leaf (join 3 chain (join 2 chain (double 1 chain))) (join 1 chain (join 1 chain (join 2 chain (join 4 chain (double 1 (double 1 chain)))))))

/-- **Chunk 549 passes the certificate test** at its node (word length 12, masks 233 and
3862); kernel-evaluated. -/
theorem chunk549_ok : ok 12 233 3862 chunk549 = true := by decide +kernel

/-- The depth of chunk 549: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk549_depth : depth chunk549 = 0 := by decide +kernel

end Erdos1183.CertChunks
