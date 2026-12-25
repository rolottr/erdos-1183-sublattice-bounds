module

public import Erdos1183.CertCore

/-!
# Certificate chunk 346 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01001110111` of word length 11: the colour-`false` ranks are the mask `141` and the
colour-`true` ranks the mask `1906`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 346: the subtree below the word `01001110111`. -/
public def chunk346 : Cert :=
    (leaf chain (join 1 chain (double 4 (join 3 chain (double 1 chain)))))

/-- **Chunk 346 passes the certificate test** at its node (word length 11, masks 141 and
1906); kernel-evaluated. -/
theorem chunk346_ok : ok 11 141 1906 chunk346 = true := by decide +kernel

/-- The depth of chunk 346: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk346_depth : depth chunk346 = 0 := by decide +kernel

end Erdos1183.CertChunks
