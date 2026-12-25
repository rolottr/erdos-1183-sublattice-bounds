module

public import Erdos1183.CertCore

/-!
# Certificate chunk 445 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0101101111` of word length 10: the colour-`false` ranks are the mask `37` and the
colour-`true` ranks the mask `986`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 445: the subtree below the word `0101101111`. -/
public def chunk445 : Cert :=
    (leaf chain (join 1 chain (join 2 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))

/-- **Chunk 445 passes the certificate test** at its node (word length 10, masks 37 and
986); kernel-evaluated. -/
theorem chunk445_ok : ok 10 37 986 chunk445 = true := by decide +kernel

/-- The depth of chunk 445: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk445_depth : depth chunk445 = 0 := by decide +kernel

end Erdos1183.CertChunks
