import DkLaw.Basic
import DkLaw.D.A20230042429

namespace DkLaw.C.B20180005505
open DkLaw

def extRefs_A20230042429_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20230042429", "21 b", 1⟩, ⟨"§ 3", "A20230042429", "21 a", 0⟩, ⟨"§ 6, stk. 2", "A20230042429", "23 a", 4⟩, ⟨"Indledning (hjemmel)", "A20230042429", "21 b", 2⟩, ⟨"Indledning (hjemmel)", "A20230042429", "23 a", 5⟩]
def expectedExtFaults_A20230042429_0 : List ParaFault := []
theorem ext_verified_A20230042429_0 : checkExtParaRefsTo DkLaw.D.A20230042429.law extRefs_A20230042429_0 = expectedExtFaults_A20230042429_0 := by decide +kernel

end DkLaw.C.B20180005505
