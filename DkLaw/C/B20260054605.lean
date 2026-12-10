import DkLaw.Basic
import DkLaw.D.A20240028029
import DkLaw.D.A20260097029

namespace DkLaw.C.B20260054605
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240028029", "43", 0⟩, ⟨"§ 1, stk. 2", "A20240028029", "45", 0⟩, ⟨"§ 2, stk. 2", "A20240028029", "118", 1⟩, ⟨"§ 2, stk. 2", "A20240028029", "126", 2⟩, ⟨"§ 4, stk. 1", "A20240028029", "44", 1⟩, ⟨"§ 4, stk. 1", "A20240028029", "44", 2⟩, ⟨"§ 7", "A20240028029", "126", 0⟩, ⟨"Indledning (hjemmel)", "A20240028029", "47", 1⟩, ⟨"Indledning (hjemmel)", "A20240028029", "47", 3⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260097029", "19", 1⟩, ⟨"§ 2, stk. 2", "A20260097029", "19", 1⟩, ⟨"§ 5", "A20260097029", "16", 3⟩, ⟨"§ 6", "A20260097029", "17", 2⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B20260054605
