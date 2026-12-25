module

public import Erdos1183.CertCore

/-!
# Certificate chunk 214 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0011011101` of word length 10: the colour-`false` ranks are the mask `275` and the
colour-`true` ranks the mask `748`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 214: the subtree below the word `0011011101`. -/
public def chunk214 : Cert :=
    (leaf chain (join 2 chain (join 1 chain (double 2 (double 2 chain)))))

/-- **Chunk 214 passes the certificate test** at its node (word length 10, masks 275 and
748); kernel-evaluated. -/
theorem chunk214_ok : ok 10 275 748 chunk214 = true := by decide +kernel

/-- The depth of chunk 214: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk214_depth : depth chunk214 = 0 := by decide +kernel

end Erdos1183.CertChunks
