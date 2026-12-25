module

public import Erdos1183.CertCore

/-!
# Certificate chunk 127 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00101111` of word length 8: the colour-`false` ranks are the mask `11` and the
colour-`true` ranks the mask `244`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 127: the subtree below the word `00101111`. -/
public def chunk127 : Cert :=
    (leaf chain (join 2 chain (join 2 chain (double 1 (double 1 chain)))))

/-- **Chunk 127 passes the certificate test** at its node (word length 8, masks 11 and
244); kernel-evaluated. -/
theorem chunk127_ok : ok 8 11 244 chunk127 = true := by decide +kernel

/-- The depth of chunk 127: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk127_depth : depth chunk127 = 0 := by decide +kernel

end Erdos1183.CertChunks
