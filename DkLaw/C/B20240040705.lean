import DkLaw.Basic
import DkLaw.D.A20230040730
import DkLaw.D.A20240092729

namespace DkLaw.C.B20240040705
open DkLaw

def extRefs_A20230040730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230040730", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20230040730", "13", 0⟩]
def expectedExtFaults_A20230040730_0 : List ParaFault := []
theorem ext_verified_A20230040730_0 : checkExtParaRefsTo DkLaw.D.A20230040730.law extRefs_A20230040730_0 = expectedExtFaults_A20230040730_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240092729", "3", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.B20240040705
