module

public import Erdos1183.CertCore

/-!
# Certificate chunk 317 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01001110001010` of word length 14: the colour-`false` ranks are the mask `11149` and the
colour-`true` ranks the mask `5234`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 317: the subtree below the word `01001110001010`. -/
public def chunk317 : Cert :=
    (leaf (join 2 chain (join 1 chain (join 4 chain (double 2 (double 2 chain))))) (join 1 chain (join 3 chain (join 2 (double 1 chain) chain))))

/-- **Chunk 317 passes the certificate test** at its node (word length 14, masks 11149 and
5234); kernel-evaluated. -/
theorem chunk317_ok : ok 14 11149 5234 chunk317 = true := by decide +kernel

/-- The depth of chunk 317: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk317_depth : depth chunk317 = 0 := by decide +kernel

end Erdos1183.CertChunks
