import DkLaw.Basic
import DkLaw.D.A20240113329
import DkLaw.D.A20260095329

namespace DkLaw.C.B20190036405
open DkLaw

def extRefs_A20240113329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240113329", "7", 2⟩, ⟨"Indledning (hjemmel)", "A20240113329", "17", 4⟩]
def expectedExtFaults_A20240113329_0 : List ParaFault := []
theorem ext_verified_A20240113329_0 : checkExtParaRefsTo DkLaw.D.A20240113329.law extRefs_A20240113329_0 = expectedExtFaults_A20240113329_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260095329", "7", 1⟩, ⟨"§ 2, stk. 2", "A20260095329", "7", 2⟩, ⟨"§ 2, stk. 2", "A20260095329", "8", 1⟩, ⟨"§ 2, stk. 2", "A20260095329", "8", 2⟩, ⟨"§ 2, stk. 2", "A20260095329", "9", 1⟩, ⟨"§ 2, stk. 2", "A20260095329", "9 c", 1⟩, ⟨"§ 2, stk. 2", "A20260095329", "9 m", 0⟩, ⟨"§ 2, stk. 2", "A20260095329", "9 a", 0⟩, ⟨"§ 2, stk. 3", "A20260095329", "9 a", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20190036405
