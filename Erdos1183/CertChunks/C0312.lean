module

public import Erdos1183.CertCore

/-!
# Certificate chunk 312 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01001101110011` of word length 14: the colour-`false` ranks are the mask `3149` and the
colour-`true` ranks the mask `13234`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 312: the subtree below the word `01001101110011`. -/
public def chunk312 : Cert :=
    (leaf chain (join 1 chain (double 4 (double 4 chain))))

/-- **Chunk 312 passes the certificate test** at its node (word length 14, masks 3149 and
13234); kernel-evaluated. -/
theorem chunk312_ok : ok 14 3149 13234 chunk312 = true := by decide +kernel

/-- The depth of chunk 312: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk312_depth : depth chunk312 = 0 := by decide +kernel

end Erdos1183.CertChunks
