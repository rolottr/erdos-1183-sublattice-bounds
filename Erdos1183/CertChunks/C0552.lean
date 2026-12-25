module

public import Erdos1183.CertCore

/-!
# Certificate chunk 552 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0110100110` of word length 10: the colour-`false` ranks are the mask `617` and the
colour-`true` ranks the mask `406`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 552: the subtree below the word `0110100110`. -/
public def chunk552 : Cert :=
    (leaf (double 3 (double 3 chain)) chain)

/-- **Chunk 552 passes the certificate test** at its node (word length 10, masks 617 and
406); kernel-evaluated. -/
theorem chunk552_ok : ok 10 617 406 chunk552 = true := by decide +kernel

/-- The depth of chunk 552: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk552_depth : depth chunk552 = 0 := by decide +kernel

end Erdos1183.CertChunks
