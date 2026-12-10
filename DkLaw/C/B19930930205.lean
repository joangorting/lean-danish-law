import DkLaw.Basic
import DkLaw.D.A20230063929

namespace DkLaw.C.B19930930205
open DkLaw

def extRefs_A20230063929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230063929", "35", 0⟩, ⟨"Indledning (hjemmel)", "A20230063929", "51", 4⟩]
def expectedExtFaults_A20230063929_0 : List ParaFault := []
theorem ext_verified_A20230063929_0 : checkExtParaRefsTo DkLaw.D.A20230063929.law extRefs_A20230063929_0 = expectedExtFaults_A20230063929_0 := by decide +kernel

end DkLaw.C.B19930930205
