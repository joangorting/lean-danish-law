import DkLaw.Basic
import DkLaw.D.A20230033929

namespace DkLaw.C.B20170127405
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230033929", "60", 2⟩, ⟨"§ 2", "A20230033929", "39", 1⟩, ⟨"§ 3", "A20230033929", "39", 1⟩, ⟨"§ 6, stk. 1", "A20230033929", "39", 1⟩, ⟨"§ 17, stk. 1", "A20230033929", "39", 1⟩, ⟨"§ 17, stk. 3", "A20230033929", "39", 1⟩, ⟨"§ 20, stk. 1", "A20230033929", "44", 1⟩, ⟨"Indledning (hjemmel)", "A20230033929", "39 a", 1⟩, ⟨"Indledning (hjemmel)", "A20230033929", "39 b", 1⟩, ⟨"Indledning (hjemmel)", "A20230033929", "60", 2⟩, ⟨"Indledning (hjemmel)", "A20230033929", "84", 1⟩, ⟨"Indledning (hjemmel)", "A20230033929", "104", 3⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

end DkLaw.C.B20170127405
