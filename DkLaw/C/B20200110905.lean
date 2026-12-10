import DkLaw.Basic
import DkLaw.D.A20230033929
import DkLaw.D.B20260078305

namespace DkLaw.C.B20200110905
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230033929", "39", 3⟩, ⟨"§ 21", "A20230033929", "39", 1⟩, ⟨"Indledning (hjemmel)", "A20230033929", "39", 4⟩, ⟨"Indledning (hjemmel)", "A20230033929", "104", 3⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_B20260078305_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "B20260078305", "4", 0⟩]
def expectedExtFaults_B20260078305_0 : List ParaFault := []
theorem ext_verified_B20260078305_0 : checkExtParaRefsTo DkLaw.D.B20260078305.law extRefs_B20260078305_0 = expectedExtFaults_B20260078305_0 := by decide +kernel

end DkLaw.C.B20200110905
