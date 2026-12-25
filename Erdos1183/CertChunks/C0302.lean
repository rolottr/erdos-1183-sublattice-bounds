module

public import Erdos1183.CertCore

/-!
# Certificate chunk 302 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0100110110` of word length 10: the colour-`false` ranks are the mask `589` and the
colour-`true` ranks the mask `434`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 302: the subtree below the word `0100110110`. -/
public def chunk302 : Cert :=
    (leaf (double 3 (double 3 chain)) (join 1 chain (double 3 chain)))

/-- **Chunk 302 passes the certificate test** at its node (word length 10, masks 589 and
434); kernel-evaluated. -/
theorem chunk302_ok : ok 10 589 434 chunk302 = true := by decide +kernel

/-- The depth of chunk 302: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk302_depth : depth chunk302 = 0 := by decide +kernel

end Erdos1183.CertChunks
