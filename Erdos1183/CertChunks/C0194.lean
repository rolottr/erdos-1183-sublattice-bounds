module

public import Erdos1183.CertCore

/-!
# Certificate chunk 194 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001101001111` of word length 12: the colour-`false` ranks are the mask `211` and the
colour-`true` ranks the mask `3884`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 194: the subtree below the word `001101001111`. -/
public def chunk194 : Cert :=
    (leaf chain (join 2 chain (join 1 chain (join 2 chain (join 3 chain (double 1 (double 1 chain)))))))

/-- **Chunk 194 passes the certificate test** at its node (word length 12, masks 211 and
3884); kernel-evaluated. -/
theorem chunk194_ok : ok 12 211 3884 chunk194 = true := by decide +kernel

/-- The depth of chunk 194: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk194_depth : depth chunk194 = 0 := by decide +kernel

end Erdos1183.CertChunks
