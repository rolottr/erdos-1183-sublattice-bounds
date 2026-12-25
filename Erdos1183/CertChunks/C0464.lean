module

public import Erdos1183.CertCore

/-!
# Certificate chunk 464 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0110001010` of word length 10: the colour-`false` ranks are the mask `697` and the
colour-`true` ranks the mask `326`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 464: the subtree below the word `0110001010`. -/
public def chunk464 : Cert :=
    (leaf (join 3 chain (double 2 (double 2 chain))) chain)

/-- **Chunk 464 passes the certificate test** at its node (word length 10, masks 697 and
326); kernel-evaluated. -/
theorem chunk464_ok : ok 10 697 326 chunk464 = true := by decide +kernel

/-- The depth of chunk 464: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk464_depth : depth chunk464 = 0 := by decide +kernel

end Erdos1183.CertChunks
