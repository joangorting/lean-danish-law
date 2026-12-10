import DkLaw.Basic
import DkLaw.D.A20230033929

namespace DkLaw.C.B20210030505
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20230033929", "76", 7⟩, ⟨"§ 1, stk. 3", "A20230033929", "39", 1⟩, ⟨"§ 1, stk. 3", "A20230033929", "39", 2⟩, ⟨"§ 1, stk. 3", "A20230033929", "39", 3⟩, ⟨"§ 1, stk. 3", "A20230033929", "50 a", 0⟩, ⟨"§ 1, stk. 3", "A20230033929", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20230033929", "76", 6⟩, ⟨"Indledning (hjemmel)", "A20230033929", "76", 7⟩, ⟨"Indledning (hjemmel)", "A20230033929", "76 b", 0⟩, ⟨"Indledning (hjemmel)", "A20230033929", "104", 3⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

end DkLaw.C.B20210030505
