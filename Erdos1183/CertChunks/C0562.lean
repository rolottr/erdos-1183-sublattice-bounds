module

public import Erdos1183.CertCore

/-!
# Certificate chunk 562 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01101110000` of word length 11: the colour-`false` ranks are the mask `1929` and the
colour-`true` ranks the mask `118`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 562: the subtree below the word `01101110000`. -/
public def chunk562 : Cert :=
    (leaf (join 3 chain (join 4 chain (double 1 (double 1 chain)))) (join 1 chain (join 1 chain (join 2 chain (double 1 chain)))))

/-- **Chunk 562 passes the certificate test** at its node (word length 11, masks 1929 and
118); kernel-evaluated. -/
theorem chunk562_ok : ok 11 1929 118 chunk562 = true := by decide +kernel

/-- The depth of chunk 562: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk562_depth : depth chunk562 = 0 := by decide +kernel

end Erdos1183.CertChunks
