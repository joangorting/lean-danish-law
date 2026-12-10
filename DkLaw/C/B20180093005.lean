import DkLaw.Basic
import DkLaw.D.A20250150029
import DkLaw.D.A20260097029

namespace DkLaw.C.B20180093005
open DkLaw

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 3", "A20250150029", "12", 3⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 1", "A20260097029", "15 d", 1⟩, ⟨"§ 1", "A20260097029", "15 d", 3⟩, ⟨"§ 6", "A20260097029", "15 d", 1⟩, ⟨"§ 6", "A20260097029", "15 d", 3⟩, ⟨"§ 8, stk. 1", "A20260097029", "15 e", 1⟩, ⟨"§ 9, stk. 1", "A20260097029", "15 e", 1⟩, ⟨"Indledning (hjemmel)", "A20260097029", "15 d", 5⟩, ⟨"Indledning (hjemmel)", "A20260097029", "15 e", 4⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B20180093005
