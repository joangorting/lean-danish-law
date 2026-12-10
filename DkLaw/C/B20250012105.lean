import DkLaw.Basic
import DkLaw.D.A20060066729
import DkLaw.D.A20240113329

namespace DkLaw.C.B20250012105
open DkLaw

def extRefs_A20060066729_0 : List ExtParaRef := [⟨"§ 28, stk. 3", "A20060066729", "11", 0⟩]
def expectedExtFaults_A20060066729_0 : List ParaFault := []
theorem ext_verified_A20060066729_0 : checkExtParaRefsTo DkLaw.D.A20060066729.law extRefs_A20060066729_0 = expectedExtFaults_A20060066729_0 := by decide +kernel

def extRefs_A20240113329_0 : List ExtParaRef := [⟨"§ 12, stk. 5", "A20240113329", "16", 0⟩, ⟨"§ 43", "A20240113329", "16 b", 0⟩, ⟨"§ 48, stk. 1", "A20240113329", "16 h", 0⟩, ⟨"Indledning (hjemmel)", "A20240113329", "12", 0⟩, ⟨"Indledning (hjemmel)", "A20240113329", "16", 10⟩, ⟨"Indledning (hjemmel)", "A20240113329", "16 h", 2⟩, ⟨"Indledning (hjemmel)", "A20240113329", "16 k", 1⟩, ⟨"Indledning (hjemmel)", "A20240113329", "21", 2⟩]
def expectedExtFaults_A20240113329_0 : List ParaFault := []
theorem ext_verified_A20240113329_0 : checkExtParaRefsTo DkLaw.D.A20240113329.law extRefs_A20240113329_0 = expectedExtFaults_A20240113329_0 := by decide +kernel

end DkLaw.C.B20250012105
