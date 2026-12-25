module

public import Erdos1183.CertCore

/-!
# Certificate chunk 172 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0011001111` of word length 10: the colour-`false` ranks are the mask `51` and the
colour-`true` ranks the mask `972`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 172: the subtree below the word `0011001111`. -/
public def chunk172 : Cert :=
    (leaf chain (join 2 chain (join 1 chain (join 3 chain (double 1 (double 1 chain))))))

/-- **Chunk 172 passes the certificate test** at its node (word length 10, masks 51 and
972); kernel-evaluated. -/
theorem chunk172_ok : ok 10 51 972 chunk172 = true := by decide +kernel

/-- The depth of chunk 172: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk172_depth : depth chunk172 = 0 := by decide +kernel

end Erdos1183.CertChunks
