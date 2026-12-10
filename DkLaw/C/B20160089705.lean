import DkLaw.Basic
import DkLaw.D.A20230033929

namespace DkLaw.C.B20160089705
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230033929", "9", 2⟩, ⟨"§ 1, stk. 1", "A20230033929", "92 b", 0⟩, ⟨"§ 1, stk. 1", "A20230033929", "92 c", 0⟩, ⟨"§ 2, stk. 1", "A20230033929", "92 b", 1⟩, ⟨"§ 4, stk. 1", "A20230033929", "9", 0⟩, ⟨"§ 4, stk. 1", "A20230033929", "9", 1⟩, ⟨"Indledning (hjemmel)", "A20230033929", "92 a", 0⟩, ⟨"Indledning (hjemmel)", "A20230033929", "92 b", 3⟩, ⟨"Indledning (hjemmel)", "A20230033929", "92 b", 4⟩, ⟨"Indledning (hjemmel)", "A20230033929", "92 c", 3⟩, ⟨"Indledning (hjemmel)", "A20230033929", "104", 3⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

end DkLaw.C.B20160089705
