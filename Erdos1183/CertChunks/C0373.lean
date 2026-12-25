module

public import Erdos1183.CertCore

/-!
# Certificate chunk 373 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010110001111` of word length 12: the colour-`false` ranks are the mask `229` and the
colour-`true` ranks the mask `3866`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 373: the subtree below the word `010110001111`. -/
public def chunk373 : Cert :=
    (leaf (join 2 chain (join 3 chain (double 1 chain))) (join 1 chain (join 2 chain (join 1 chain (join 4 chain (double 1 (double 1 chain)))))))

/-- **Chunk 373 passes the certificate test** at its node (word length 12, masks 229 and
3866); kernel-evaluated. -/
theorem chunk373_ok : ok 12 229 3866 chunk373 = true := by decide +kernel

/-- The depth of chunk 373: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk373_depth : depth chunk373 = 0 := by decide +kernel

end Erdos1183.CertChunks
