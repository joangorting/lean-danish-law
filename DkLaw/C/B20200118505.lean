import DkLaw.Basic
import DkLaw.D.A20200001229

namespace DkLaw.C.B20200118505
open DkLaw

def extRefs_A20200001229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200001229", "5", 3⟩, ⟨"Indledning (hjemmel)", "A20200001229", "5", 4⟩, ⟨"Indledning (hjemmel)", "A20200001229", "5", 8⟩, ⟨"Indledning (hjemmel)", "A20200001229", "8", 3⟩]
def expectedExtFaults_A20200001229_0 : List ParaFault := []
theorem ext_verified_A20200001229_0 : checkExtParaRefsTo DkLaw.D.A20200001229.law extRefs_A20200001229_0 = expectedExtFaults_A20200001229_0 := by decide +kernel

end DkLaw.C.B20200118505
