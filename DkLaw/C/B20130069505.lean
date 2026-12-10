import DkLaw.Basic
import DkLaw.D.A20230033929

namespace DkLaw.C.B20130069505
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230033929", "88", 0⟩, ⟨"§ 18, stk. 4", "A20230033929", "90", 2⟩, ⟨"Indledning (hjemmel)", "A20230033929", "88", 2⟩, ⟨"Indledning (hjemmel)", "A20230033929", "92", 3⟩, ⟨"Indledning (hjemmel)", "A20230033929", "104", 3⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

end DkLaw.C.B20130069505
