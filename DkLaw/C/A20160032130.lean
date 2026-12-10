import DkLaw.Basic
import DkLaw.D.A20230109329

namespace DkLaw.C.A20160032130
open DkLaw

def extRefs_A20230109329_0 : List ExtParaRef := [⟨"§ 2", "A20230109329", "2", 0⟩, ⟨"§ 2", "A20230109329", "65", 0⟩, ⟨"§ 2", "A20230109329", "71", 0⟩, ⟨"§ 37", "A20230109329", "47", 1⟩, ⟨"§ 38, stk. 4", "A20230109329", "38", 5⟩, ⟨"§ 38, stk. 4", "A20230109329", "39", 3⟩, ⟨"§ 38, stk. 4", "A20230109329", "50", 4⟩, ⟨"§ 38, stk. 4", "A20230109329", "66 b", 3⟩, ⟨"§ 38, stk. 4", "A20230109329", "68", 2⟩, ⟨"§ 38, stk. 4", "A20230109329", "75 a", 0⟩]
def expectedExtFaults_A20230109329_0 : List ParaFault := []
theorem ext_verified_A20230109329_0 : checkExtParaRefsTo DkLaw.D.A20230109329.law extRefs_A20230109329_0 = expectedExtFaults_A20230109329_0 := by decide +kernel

end DkLaw.C.A20160032130
