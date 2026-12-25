module

public import Erdos1183.CertCore

/-!
# Certificate chunk 231 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001110110100010` of word length 15: the colour-`false` ranks are the mask `23843` and the
colour-`true` ranks the mask `8924`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 231: the subtree below the word `001110110100010`. -/
public def chunk231 : Cert :=
    (leaf (join 1 chain (join 4 chain (join 3 chain (double 2 (double 2 chain))))) (join 2 chain (join 1 chain (join 6 (double 3 chain) chain))))

/-- **Chunk 231 passes the certificate test** at its node (word length 15, masks 23843 and
8924); kernel-evaluated. -/
theorem chunk231_ok : ok 15 23843 8924 chunk231 = true := by decide +kernel

/-- The depth of chunk 231: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk231_depth : depth chunk231 = 0 := by decide +kernel

end Erdos1183.CertChunks
