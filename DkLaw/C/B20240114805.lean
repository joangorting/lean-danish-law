import DkLaw.Basic
import DkLaw.D.A20250150029
import DkLaw.D.A20260084929

namespace DkLaw.C.B20240114805
open DkLaw

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20250150029", "16 c", 4⟩, ⟨"§ 3, stk. 1", "A20250150029", "16 c", 5⟩, ⟨"§ 3, stk. 1", "A20250150029", "16 c", 6⟩, ⟨"§ 3, stk. 1", "A20250150029", "16 c", 7⟩, ⟨"§ 3, stk. 1", "A20250150029", "16 c", 8⟩, ⟨"§ 3, stk. 1", "A20250150029", "16 c", 9⟩, ⟨"Indledning (hjemmel)", "A20250150029", "16 c", 14⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260084929_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260084929", "21", 0⟩, ⟨"§ 2, stk. 1", "A20260084929", "22", 0⟩, ⟨"§ 4, stk. 1", "A20260084929", "21", 2⟩, ⟨"§ 4, stk. 1", "A20260084929", "22", 0⟩, ⟨"§ 4, stk. 2", "A20260084929", "21", 2⟩, ⟨"§ 4, stk. 2", "A20260084929", "19 c", 0⟩, ⟨"§ 4, stk. 2", "A20260084929", "22", 0⟩, ⟨"§ 10, stk. 4", "A20260084929", "23", 2⟩]
def expectedExtFaults_A20260084929_0 : List ParaFault := []
theorem ext_verified_A20260084929_0 : checkExtParaRefsTo DkLaw.D.A20260084929.law extRefs_A20260084929_0 = expectedExtFaults_A20260084929_0 := by decide +kernel

end DkLaw.C.B20240114805
