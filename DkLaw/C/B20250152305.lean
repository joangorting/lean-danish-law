import DkLaw.Basic
import DkLaw.D.A20230033929
import DkLaw.D.B20260040505

namespace DkLaw.C.B20250152305
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230033929", "39", 4⟩, ⟨"Indledning (hjemmel)", "A20230033929", "104", 3⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_B20260040505_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "B20260040505", "1", 0⟩]
def expectedExtFaults_B20260040505_0 : List ParaFault := []
theorem ext_verified_B20260040505_0 : checkExtParaRefsTo DkLaw.D.B20260040505.law extRefs_B20260040505_0 = expectedExtFaults_B20260040505_0 := by decide +kernel

end DkLaw.C.B20250152305
