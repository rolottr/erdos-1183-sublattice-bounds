module

public import Erdos1183.CertCore

/-!
# Certificate chunk 149 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00110001011011101` of word length 17: the colour-`false` ranks are the mask `35187` and the
colour-`true` ranks the mask `95884`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 149: the subtree below the word `00110001011011101`. -/
public def chunk149 : Cert :=
    (leaf (join 1 chain (join 3 chain (join 2 (double 1 chain) chain))) (join 2 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 chain))))))))

/-- **Chunk 149 passes the certificate test** at its node (word length 17, masks 35187 and
95884); kernel-evaluated. -/
theorem chunk149_ok : ok 17 35187 95884 chunk149 = true := by decide +kernel

/-- The depth of chunk 149: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk149_depth : depth chunk149 = 0 := by decide +kernel

end Erdos1183.CertChunks
