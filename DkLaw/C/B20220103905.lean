import DkLaw.Basic
import DkLaw.D.A20240100829
import DkLaw.D.A20260095329

namespace DkLaw.C.B20220103905
open DkLaw

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240100829", "17", 0⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260095329", "9 k", 1⟩, ⟨"§ 3, stk. 2", "A20260095329", "9 k", 1⟩, ⟨"§ 4", "A20260095329", "9 k", 1⟩, ⟨"§ 5, stk. 1", "A20260095329", "9 k", 1⟩, ⟨"§ 5, stk. 3", "A20260095329", "9 k", 1⟩, ⟨"§ 8", "A20260095329", "59", 5⟩, ⟨"Indledning (hjemmel)", "A20260095329", "9 k", 4⟩, ⟨"Indledning (hjemmel)", "A20260095329", "9 k", 6⟩, ⟨"Indledning (hjemmel)", "A20260095329", "9 k", 8⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20220103905
