module

public import Erdos1183.CertCore

/-!
# Certificate chunk 271 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0100101111` of word length 10: the colour-`false` ranks are the mask `45` and the
colour-`true` ranks the mask `978`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 271: the subtree below the word `0100101111`. -/
public def chunk271 : Cert :=
    (leaf chain (join 1 chain (join 3 chain (join 2 chain (double 1 (double 1 chain))))))

/-- **Chunk 271 passes the certificate test** at its node (word length 10, masks 45 and
978); kernel-evaluated. -/
theorem chunk271_ok : ok 10 45 978 chunk271 = true := by decide +kernel

/-- The depth of chunk 271: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk271_depth : depth chunk271 = 0 := by decide +kernel

end Erdos1183.CertChunks
