import DkLaw.Basic
import DkLaw.D.A20240028029
import DkLaw.D.A20260066729
import DkLaw.D.A20260080829

namespace DkLaw.C.B20240123705
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240028029", "38 a", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 2", "A20260066729", "18 a", 2⟩, ⟨"§ 4", "A20260066729", "18 a", 2⟩, ⟨"§ 8", "A20260066729", "18 a", 1⟩, ⟨"§ 9, stk. 2", "A20260066729", "18 e", 3⟩, ⟨"§ 9, stk. 3", "A20260066729", "18 d", 3⟩, ⟨"§ 11", "A20260066729", "18 b", 2⟩, ⟨"§ 15, stk. 1", "A20260066729", "18 d", 3⟩, ⟨"§ 15, stk. 2", "A20260066729", "18 d", 3⟩, ⟨"§ 17, stk. 2", "A20260066729", "24", 5⟩, ⟨"§ 22, stk. 1", "A20260066729", "18 e", 3⟩, ⟨"§ 22, stk. 1", "A20260066729", "18 e", 4⟩, ⟨"§ 22, stk. 2", "A20260066729", "18 f", 2⟩, ⟨"§ 22, stk. 5", "A20260066729", "18 a", 0⟩, ⟨"§ 22, stk. 5", "A20260066729", "18 e", 3⟩, ⟨"§ 22, stk. 5", "A20260066729", "18 e", 4⟩, ⟨"§ 23, stk. 2", "A20260066729", "18 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260066729", "18 b", 5⟩, ⟨"Indledning (hjemmel)", "A20260066729", "18 d", 7⟩, ⟨"Indledning (hjemmel)", "A20260066729", "18 e", 5⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 7", "A20260080829", "47", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.B20240123705
