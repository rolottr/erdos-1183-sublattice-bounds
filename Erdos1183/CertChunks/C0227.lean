module

public import Erdos1183.CertCore

/-!
# Certificate chunk 227 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001110101` of word length 9: the colour-`false` ranks are the mask `163` and the
colour-`true` ranks the mask `348`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 227: the subtree below the word `001110101`. -/
public def chunk227 : Cert :=
    (leaf chain (join 2 chain (double 2 (double 2 chain))))

/-- **Chunk 227 passes the certificate test** at its node (word length 9, masks 163 and
348); kernel-evaluated. -/
theorem chunk227_ok : ok 9 163 348 chunk227 = true := by decide +kernel

/-- The depth of chunk 227: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk227_depth : depth chunk227 = 0 := by decide +kernel

end Erdos1183.CertChunks
