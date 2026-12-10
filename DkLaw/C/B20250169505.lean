import DkLaw.Basic
import DkLaw.D.A20240028029
import DkLaw.D.A20250110529
import DkLaw.D.A20260066729
import DkLaw.D.A20260066829

namespace DkLaw.C.B20250169505
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20240028029", "6", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20250110529_0 : List ExtParaRef := [⟨"§ 2, stk. 6", "A20250110529", "5 c", 0⟩]
def expectedExtFaults_A20250110529_0 : List ParaFault := []
theorem ext_verified_A20250110529_0 : checkExtParaRefsTo DkLaw.D.A20250110529.law extRefs_A20250110529_0 = expectedExtFaults_A20250110529_0 := by decide +kernel

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260066729", "48", 4⟩, ⟨"§ 2, stk. 1", "A20260066729", "50", 0⟩, ⟨"§ 2, stk. 1", "A20260066729", "49", 1⟩, ⟨"§ 2, stk. 2", "A20260066729", "48", 5⟩, ⟨"§ 2, stk. 5", "A20260066729", "88", 0⟩, ⟨"§ 3", "A20260066729", "55", 0⟩, ⟨"§ 3", "A20260066729", "49", 1⟩, ⟨"§ 3", "A20260066729", "58 b", 0⟩, ⟨"§ 4, stk. 1", "A20260066729", "48", 6⟩, ⟨"§ 4, stk. 1", "A20260066729", "52", 4⟩, ⟨"§ 4, stk. 1", "A20260066729", "52", 5⟩, ⟨"§ 4, stk. 1", "A20260066729", "49 b", 6⟩, ⟨"§ 4, stk. 2", "A20260066729", "49", 4⟩, ⟨"§ 4, stk. 2", "A20260066729", "55", 0⟩, ⟨"§ 5, stk. 1", "A20260066729", "4", 2⟩, ⟨"§ 5, stk. 1", "A20260066729", "55", 0⟩, ⟨"§ 5, stk. 2", "A20260066729", "4", 2⟩, ⟨"§ 5, stk. 2", "A20260066729", "55", 0⟩, ⟨"§ 5, stk. 3", "A20260066729", "49", 9⟩, ⟨"§ 6, stk. 1", "A20260066729", "10 a", 1⟩, ⟨"§ 6, stk. 1", "A20260066729", "10 a", 2⟩, ⟨"§ 6, stk. 2", "A20260066729", "10 a", 3⟩, ⟨"§ 6, stk. 2", "A20260066729", "55", 0⟩, ⟨"§ 6, stk. 3", "A20260066729", "10 a", 4⟩, ⟨"§ 7, stk. 1", "A20260066729", "2", 0⟩, ⟨"§ 8, stk. 2", "A20260066729", "40 a", 0⟩, ⟨"§ 8, stk. 8", "A20260066729", "81", 1⟩, ⟨"§ 8, stk. 8", "A20260066729", "81", 2⟩, ⟨"Indledning (hjemmel)", "A20260066729", "59", 4⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

def extRefs_A20260066829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260066829", "2", 0⟩]
def expectedExtFaults_A20260066829_0 : List ParaFault := []
theorem ext_verified_A20260066829_0 : checkExtParaRefsTo DkLaw.D.A20260066829.law extRefs_A20260066829_0 = expectedExtFaults_A20260066829_0 := by decide +kernel

end DkLaw.C.B20250169505
