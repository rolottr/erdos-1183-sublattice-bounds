module

public import Erdos1183.CertCore

/-!
# Certificate chunk 23 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00100111000100100` of word length 17: the colour-`false` ranks are the mask `112411` and the
colour-`true` ranks the mask `18660`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 23: the subtree below the word `00100111000100100`. -/
public def chunk23 : Cert :=
    (leaf (double 4 (double 4 (double 4 chain))) (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))

/-- **Chunk 23 passes the certificate test** at its node (word length 17, masks 112411 and
18660); kernel-evaluated. -/
theorem chunk23_ok : ok 17 112411 18660 chunk23 = true := by decide +kernel

/-- The depth of chunk 23: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk23_depth : depth chunk23 = 0 := by decide +kernel

end Erdos1183.CertChunks
