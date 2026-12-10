import DkLaw.Basic
import DkLaw.D.A20240015229
import DkLaw.D.A20260095329

namespace DkLaw.C.B20250161105
open DkLaw

def extRefs_A20240015229_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20240015229", "43", 2⟩]
def expectedExtFaults_A20240015229_0 : List ParaFault := []
theorem ext_verified_A20240015229_0 : checkExtParaRefsTo DkLaw.D.A20240015229.law extRefs_A20240015229_0 = expectedExtFaults_A20240015229_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260095329", "9 j", 1⟩, ⟨"§ 4", "A20260095329", "9 j", 1⟩, ⟨"§ 4", "A20260095329", "9 j", 6⟩, ⟨"§ 4", "A20260095329", "21 a", 0⟩, ⟨"§ 5, stk. 1", "A20260095329", "9 j", 1⟩, ⟨"Indledning (hjemmel)", "A20260095329", "9 j", 10⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20250161105
