module

public import Erdos1183.CertCore

/-!
# Certificate chunk 235 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00111011010001111` of word length 17: the colour-`false` ranks are the mask `7459` and the
colour-`true` ranks the mask `123612`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 235: the subtree below the word `00111011010001111`. -/
public def chunk235 : Cert :=
    (leaf (join 1 chain (join 4 chain (join 3 chain (join 2 chain (double 1 chain))))) (join 2 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (double 1 (double 1 chain)))))))

/-- **Chunk 235 passes the certificate test** at its node (word length 17, masks 7459 and
123612); kernel-evaluated. -/
theorem chunk235_ok : ok 17 7459 123612 chunk235 = true := by decide +kernel

/-- The depth of chunk 235: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk235_depth : depth chunk235 = 0 := by decide +kernel

end Erdos1183.CertChunks
