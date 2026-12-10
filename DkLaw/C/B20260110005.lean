import DkLaw.Basic
import DkLaw.D.A20250150029
import DkLaw.D.A20260046529

namespace DkLaw.C.B20260110005
open DkLaw

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250150029", "2", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 1", "A20260046529", "20", 1⟩, ⟨"§ 4, stk. 2", "A20260046529", "20", 1⟩, ⟨"§ 4, stk. 3", "A20260046529", "21 b", 2⟩, ⟨"§ 4, stk. 3", "A20260046529", "20", 1⟩, ⟨"Indledning (hjemmel)", "A20260046529", "21 b", 6⟩, ⟨"Indledning (hjemmel)", "A20260046529", "34", 2⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

end DkLaw.C.B20260110005
