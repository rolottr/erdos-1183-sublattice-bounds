module

public import Erdos1183.CertCore

/-!
# Certificate chunk 345 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0100111011011` of word length 13: the colour-`false` ranks are the mask `1165` and the
colour-`true` ranks the mask `7026`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 345: the subtree below the word `0100111011011`. -/
public def chunk345 : Cert :=
    (leaf chain (join 1 chain (join 3 chain (double 1 (join 1 chain (double 3 chain))))))

/-- **Chunk 345 passes the certificate test** at its node (word length 13, masks 1165 and
7026); kernel-evaluated. -/
theorem chunk345_ok : ok 13 1165 7026 chunk345 = true := by decide +kernel

/-- The depth of chunk 345: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk345_depth : depth chunk345 = 0 := by decide +kernel

end Erdos1183.CertChunks
