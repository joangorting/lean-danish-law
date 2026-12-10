import DkLaw.Basic
import DkLaw.D.A20240028029
import DkLaw.D.A20250122129

namespace DkLaw.C.B20260053405
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 20, stk. 1", "A20240028029", "97 b", 0⟩, ⟨"§ 20, stk. 2", "A20240028029", "97 b", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20250122129", "7 c", 0⟩, ⟨"§ 5, stk. 1", "A20250122129", "11 a", 0⟩, ⟨"§ 7", "A20250122129", "7 e", 0⟩, ⟨"§ 8", "A20250122129", "11 a", 0⟩, ⟨"§ 11, stk. 1", "A20250122129", "11 a", 0⟩, ⟨"§ 14, stk. 1", "A20250122129", "13 f", 1⟩, ⟨"§ 15", "A20250122129", "13 b", 5⟩, ⟨"§ 17, stk. 1", "A20250122129", "13 b", 7⟩, ⟨"Indledning (hjemmel)", "A20250122129", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20250122129", "14", 0⟩, ⟨"Indledning (hjemmel)", "A20250122129", "69", 0⟩, ⟨"Indledning (hjemmel)", "A20250122129", "69 b", 0⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := []
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

end DkLaw.C.B20260053405
