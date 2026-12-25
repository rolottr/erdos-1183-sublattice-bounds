module

public import Erdos1183.CertCore

/-!
# Certificate chunk 468 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`011000101101110000` of word length 18: the colour-`false` ranks are the mask `246969` and the
colour-`true` ranks the mask `15174`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 468: the subtree below the word `011000101101110000`. -/
public def chunk468 : Cert :=
    (leaf (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (double 1 (double 1 chain))))))) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 chain))))))))

/-- **Chunk 468 passes the certificate test** at its node (word length 18, masks 246969 and
15174); kernel-evaluated. -/
theorem chunk468_ok : ok 18 246969 15174 chunk468 = true := by decide +kernel

/-- The depth of chunk 468: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk468_depth : depth chunk468 = 0 := by decide +kernel

end Erdos1183.CertChunks
