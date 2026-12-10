import DkLaw.Basic
import DkLaw.D.A20190078729
import DkLaw.D.A20260095329

namespace DkLaw.C.B20240076305
open DkLaw

def extRefs_A20190078729_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20190078729", "9 a", 2⟩, ⟨"§ 2, stk. 1", "A20190078729", "9 a", 1⟩, ⟨"Indledning (hjemmel)", "A20190078729", "13", 2⟩]
def expectedExtFaults_A20190078729_0 : List ParaFault := []
theorem ext_verified_A20190078729_0 : checkExtParaRefsTo DkLaw.D.A20190078729.law extRefs_A20190078729_0 = expectedExtFaults_A20190078729_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260095329", "7", 0⟩, ⟨"§ 2, stk. 2", "A20260095329", "8", 1⟩, ⟨"§ 2, stk. 2", "A20260095329", "8", 2⟩, ⟨"§ 2, stk. 2", "A20260095329", "9", 1⟩, ⟨"§ 2, stk. 2", "A20260095329", "9 m", 0⟩, ⟨"§ 2, stk. 2", "A20260095329", "9 a", 0⟩, ⟨"§ 2, stk. 2", "A20260095329", "9 i", 5⟩, ⟨"§ 2, stk. 2", "A20260095329", "9 i", 6⟩, ⟨"§ 2, stk. 3", "A20260095329", "9 a", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20240076305
