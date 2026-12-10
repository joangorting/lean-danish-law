import DkLaw.Basic
import DkLaw.D.A20230033929

namespace DkLaw.C.B20250160905
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 2", "A20230033929", "50 a", 1⟩, ⟨"§ 11, stk. 1", "A20230033929", "50 a", 1⟩, ⟨"§ 13, stk. 1", "A20230033929", "50 a", 0⟩, ⟨"§ 13, stk. 2", "A20230033929", "50 a", 0⟩, ⟨"§ 15, stk. 1", "A20230033929", "50 a", 1⟩, ⟨"§ 16", "A20230033929", "44", 1⟩, ⟨"Indledning (hjemmel)", "A20230033929", "39 a", 1⟩, ⟨"Indledning (hjemmel)", "A20230033929", "50 c", 0⟩, ⟨"Indledning (hjemmel)", "A20230033929", "104", 3⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

end DkLaw.C.B20250160905
