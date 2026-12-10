import DkLaw.Basic
import DkLaw.D.A20260046529

namespace DkLaw.C.B20250117905
open DkLaw

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 2", "A20260046529", "2", 1⟩, ⟨"§ 8, stk. 2", "A20260046529", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20260046529", "2 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260046529", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20260046529", "14", 3⟩, ⟨"Indledning (hjemmel)", "A20260046529", "14 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260046529", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20260046529", "26 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260046529", "34", 2⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

end DkLaw.C.B20250117905
