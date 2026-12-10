import DkLaw.Basic
import DkLaw.D.A20230033929

namespace DkLaw.C.B20180068105
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 2", "A20230033929", "39", 1⟩, ⟨"§ 4", "A20230033929", "39", 1⟩, ⟨"§ 5, stk. 1", "A20230033929", "39", 1⟩, ⟨"§ 9, stk. 1", "A20230033929", "39", 1⟩, ⟨"Indledning (hjemmel)", "A20230033929", "40 c", 2⟩, ⟨"Indledning (hjemmel)", "A20230033929", "43 a", 0⟩, ⟨"Indledning (hjemmel)", "A20230033929", "104", 3⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

end DkLaw.C.B20180068105
