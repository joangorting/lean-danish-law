import DkLaw.Basic
import DkLaw.D.A20240114929

namespace DkLaw.C.B20160083105
open DkLaw

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 1", "A20240114929", "14", 0⟩, ⟨"§ 1", "A20240114929", "14 a", 0⟩, ⟨"§ 6, stk. 1", "A20240114929", "76", 0⟩, ⟨"§ 8, stk. 1", "A20240114929", "14", 3⟩, ⟨"Indledning (hjemmel)", "A20240114929", "5", 1⟩, ⟨"Indledning (hjemmel)", "A20240114929", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20240114929", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "16", 1⟩, ⟨"Indledning (hjemmel)", "A20240114929", "16", 3⟩, ⟨"Indledning (hjemmel)", "A20240114929", "70", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "78", 5⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

end DkLaw.C.B20160083105
