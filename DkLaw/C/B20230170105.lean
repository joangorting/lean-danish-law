import DkLaw.Basic
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229

namespace DkLaw.C.B20230170105
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064129", "13", 1⟩, ⟨"§ 1, stk. 1", "A20260064129", "13", 3⟩, ⟨"Indledning (hjemmel)", "A20260064129", "13 a", 4⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064229", "165", 0⟩, ⟨"§ 1, stk. 1", "A20260064229", "168", 0⟩, ⟨"Indledning (hjemmel)", "A20260064229", "172", 3⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

end DkLaw.C.B20230170105
