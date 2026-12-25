module

public import Erdos1183.CertCore

/-!
# Certificate chunk 350 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0101001010` of word length 10: the colour-`false` ranks are the mask `693` and the
colour-`true` ranks the mask `330`.  It has 2 leaves, 1 nodes and depth 1.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 350: the subtree below the word `0101001010`. -/
public def chunk350 : Cert :=
    (node (leaf (double 5 (join 4 (double 2 chain) chain)) chain)
    (leaf (join 4 (double 2 chain) (join 1 chain (double 2 chain))) (join 1 chain (join 2 chain (join 3 chain (double 2 chain))))))

/-- **Chunk 350 passes the certificate test** at its node (word length 10, masks 693 and
330); kernel-evaluated. -/
theorem chunk350_ok : ok 10 693 330 chunk350 = true := by decide +kernel

/-- The depth of chunk 350: the longest branch below the root of the chunk has 1 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk350_depth : depth chunk350 = 1 := by decide +kernel

end Erdos1183.CertChunks
