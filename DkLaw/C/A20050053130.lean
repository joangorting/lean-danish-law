import DkLaw.Basic
import DkLaw.D.A20250129829
import DkLaw.D.A20260011829

namespace DkLaw.C.A20050053130
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20250129829", "29", 0⟩, ⟨"§ 4, stk. 1", "A20250129829", "29 c", 0⟩, ⟨"§ 4, stk. 1", "A20250129829", "41 b", 3⟩, ⟨"§ 4, stk. 1", "A20250129829", "41 c", 3⟩, ⟨"§ 4, stk. 1", "A20250129829", "41 f", 1⟩, ⟨"§ 4, stk. 1", "A20250129829", "41 f", 3⟩, ⟨"§ 4, stk. 1", "A20250129829", "41 f", 5⟩, ⟨"§ 4, stk. 1", "A20250129829", "729 c", 1⟩, ⟨"§ 4, stk. 1", "A20250129829", "189", 0⟩, ⟨"§ 4, stk. 2", "A20250129829", "41 d", 3⟩, ⟨"§ 4, stk. 2", "A20250129829", "41 f", 2⟩, ⟨"§ 4, stk. 2", "A20250129829", "729 a", 3⟩, ⟨"§ 4, stk. 2", "A20250129829", "729 b", 2⟩, ⟨"§ 4, stk. 2", "A20250129829", "729 a", 4⟩, ⟨"§ 4, stk. 2", "A20250129829", "729 d", 3⟩, ⟨"§ 14", "A20250129829", "760", 2⟩, ⟨"§ 14", "A20250129829", "796", 3⟩, ⟨"§ 14", "A20250129829", "806", 3⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 15, stk. 2", "A20260011829", "53", 0⟩, ⟨"§ 15, stk. 2", "A20260011829", "54", 0⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.A20050053130
