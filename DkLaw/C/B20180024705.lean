import DkLaw.Basic
import DkLaw.D.A20190003029
import DkLaw.D.A20260025729

namespace DkLaw.C.B20180024705
open DkLaw

def extRefs_A20190003029_0 : List ExtParaRef := [⟨"§ 154, stk. 2", "A20190003029", "4", 3⟩, ⟨"§ 155, stk. 2", "A20190003029", "4", 3⟩, ⟨"§ 155, stk. 4", "A20190003029", "11", 1⟩]
def expectedExtFaults_A20190003029_0 : List ParaFault := []
theorem ext_verified_A20190003029_0 : checkExtParaRefsTo DkLaw.D.A20190003029.law extRefs_A20190003029_0 = expectedExtFaults_A20190003029_0 := by decide +kernel

def extRefs_A20260025729_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260025729", "3", 0⟩, ⟨"§ 3, stk. 2", "A20260025729", "3", 0⟩, ⟨"§ 3, stk. 3", "A20260025729", "3", 0⟩, ⟨"§ 8, stk. 3", "A20260025729", "3", 0⟩, ⟨"§ 151", "A20260025729", "12", 0⟩]
def expectedExtFaults_A20260025729_0 : List ParaFault := []
theorem ext_verified_A20260025729_0 : checkExtParaRefsTo DkLaw.D.A20260025729.law extRefs_A20260025729_0 = expectedExtFaults_A20260025729_0 := by decide +kernel

end DkLaw.C.B20180024705
