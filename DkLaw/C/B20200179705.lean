import DkLaw.Basic
import DkLaw.D.A20260064429

namespace DkLaw.C.B20200179705
open DkLaw

def extRefs_A20260064429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064429", "64", 0⟩, ⟨"§ 3, stk. 1", "A20260064429", "74", 0⟩, ⟨"Indledning (hjemmel)", "A20260064429", "64", 4⟩, ⟨"Indledning (hjemmel)", "A20260064429", "74", 2⟩]
def expectedExtFaults_A20260064429_0 : List ParaFault := []
theorem ext_verified_A20260064429_0 : checkExtParaRefsTo DkLaw.D.A20260064429.law extRefs_A20260064429_0 = expectedExtFaults_A20260064429_0 := by decide +kernel

end DkLaw.C.B20200179705
