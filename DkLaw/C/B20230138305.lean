import DkLaw.Basic
import DkLaw.D.A20220070030
import DkLaw.D.A20260040229

namespace DkLaw.C.B20230138305
open DkLaw

def extRefs_A20220070030_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20220070030", "16", 1⟩, ⟨"§ 1, stk. 1", "A20220070030", "7", 0⟩, ⟨"§ 2, stk. 3", "A20220070030", "1", 1⟩, ⟨"§ 2, stk. 3", "A20220070030", "16", 2⟩, ⟨"Indledning (hjemmel)", "A20220070030", "16", 3⟩]
def expectedExtFaults_A20220070030_0 : List ParaFault := []
theorem ext_verified_A20220070030_0 : checkExtParaRefsTo DkLaw.D.A20220070030.law extRefs_A20220070030_0 = expectedExtFaults_A20220070030_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20260040229", "3", 1⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

end DkLaw.C.B20230138305
