import DkLaw.Basic
import DkLaw.D.A20230033929

namespace DkLaw.C.B20240081505
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20230033929", "39", 1⟩, ⟨"§ 5, stk. 2", "A20230033929", "39", 1⟩, ⟨"Indledning (hjemmel)", "A20230033929", "60", 5⟩, ⟨"Indledning (hjemmel)", "A20230033929", "61", 2⟩, ⟨"Indledning (hjemmel)", "A20230033929", "104", 3⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

end DkLaw.C.B20240081505
