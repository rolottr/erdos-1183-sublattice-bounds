module

public import Erdos1183.CertCore

/-!
# Certificate chunk 516 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`011001110100100010` of word length 18: the colour-`false` ranks are the mask `191769` and the
colour-`true` ranks the mask `70374`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 516: the subtree below the word `011001110100100010`. -/
public def chunk516 : Cert :=
    (leaf (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 chain))))))) (join 1 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) chain)))))

/-- **Chunk 516 passes the certificate test** at its node (word length 18, masks 191769 and
70374); kernel-evaluated. -/
theorem chunk516_ok : ok 18 191769 70374 chunk516 = true := by decide +kernel

/-- The depth of chunk 516: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk516_depth : depth chunk516 = 0 := by decide +kernel

end Erdos1183.CertChunks
