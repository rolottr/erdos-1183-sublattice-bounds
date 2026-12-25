module

public import Erdos1183.CertCore

/-!
# Certificate chunk 506 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01100110101000` of word length 14: the colour-`false` ranks are the mask `15001` and the
colour-`true` ranks the mask `1382`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 506: the subtree below the word `01100110101000`. -/
public def chunk506 : Cert :=
    (leaf (join 3 chain (join 1 chain (join 3 chain (double 2 (double 2 chain))))) (join 1 chain (join 1 chain (join 3 chain (join 1 chain (double 2 chain))))))

/-- **Chunk 506 passes the certificate test** at its node (word length 14, masks 15001 and
1382); kernel-evaluated. -/
theorem chunk506_ok : ok 14 15001 1382 chunk506 = true := by decide +kernel

/-- The depth of chunk 506: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk506_depth : depth chunk506 = 0 := by decide +kernel

end Erdos1183.CertChunks
