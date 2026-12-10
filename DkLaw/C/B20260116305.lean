import DkLaw.Basic
import DkLaw.D.A20240100829
import DkLaw.D.A20250175830

namespace DkLaw.C.B20260116305
open DkLaw

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 3", "A20240100829", "54", 4⟩, ⟨"§ 6, stk. 1", "A20240100829", "54", 4⟩, ⟨"Indledning (hjemmel)", "A20240100829", "54", 6⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

def extRefs_A20250175830_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20250175830", "4", 3⟩]
def expectedExtFaults_A20250175830_0 : List ParaFault := []
theorem ext_verified_A20250175830_0 : checkExtParaRefsTo DkLaw.D.A20250175830.law extRefs_A20250175830_0 = expectedExtFaults_A20250175830_0 := by decide +kernel

end DkLaw.C.B20260116305
