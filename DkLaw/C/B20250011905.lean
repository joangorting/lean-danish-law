import DkLaw.Basic
import DkLaw.D.A20060066729
import DkLaw.D.A20240113329

namespace DkLaw.C.B20250011905
open DkLaw

def extRefs_A20060066729_0 : List ExtParaRef := [⟨"§ 30, stk. 4", "A20060066729", "11", 0⟩]
def expectedExtFaults_A20060066729_0 : List ParaFault := []
theorem ext_verified_A20060066729_0 : checkExtParaRefsTo DkLaw.D.A20060066729.law extRefs_A20060066729_0 = expectedExtFaults_A20060066729_0 := by decide +kernel

def extRefs_A20240113329_0 : List ExtParaRef := [⟨"§ 12, stk. 3", "A20240113329", "16", 0⟩, ⟨"§ 34, stk. 1", "A20240113329", "16", 0⟩, ⟨"§ 45", "A20240113329", "16 b", 0⟩, ⟨"§ 50, stk. 1", "A20240113329", "16 h", 0⟩, ⟨"Indledning (hjemmel)", "A20240113329", "12", 0⟩, ⟨"Indledning (hjemmel)", "A20240113329", "16", 10⟩, ⟨"Indledning (hjemmel)", "A20240113329", "16 h", 2⟩, ⟨"Indledning (hjemmel)", "A20240113329", "16 k", 1⟩, ⟨"Indledning (hjemmel)", "A20240113329", "21", 2⟩]
def expectedExtFaults_A20240113329_0 : List ParaFault := []
theorem ext_verified_A20240113329_0 : checkExtParaRefsTo DkLaw.D.A20240113329.law extRefs_A20240113329_0 = expectedExtFaults_A20240113329_0 := by decide +kernel

end DkLaw.C.B20250011905
