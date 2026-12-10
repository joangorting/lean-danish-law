import DkLaw.Basic
import DkLaw.D.A20240001229
import DkLaw.D.A20250150029

namespace DkLaw.C.B20250088305
open DkLaw

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240001229", "39", 1⟩, ⟨"§ 1, stk. 2", "A20240001229", "40", 0⟩, ⟨"§ 3, stk. 1", "A20240001229", "39", 2⟩, ⟨"§ 3, stk. 2", "A20240001229", "39", 2⟩, ⟨"§ 3, stk. 3", "A20240001229", "39", 2⟩, ⟨"§ 3, stk. 4", "A20240001229", "39", 1⟩, ⟨"Indledning (hjemmel)", "A20240001229", "42", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250150029", "2", 1⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.B20250088305
