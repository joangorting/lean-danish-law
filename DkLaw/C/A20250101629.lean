import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260064129

namespace DkLaw.C.A20250101629
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 254, stk. 1", "A20250129429", "55", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 21, stk. 5", "A20250129829", "135", 0⟩, ⟨"§ 243, stk. 1", "A20250129829", "486", 0⟩, ⟨"§ 243, stk. 2", "A20250129829", "486", 0⟩, ⟨"§ 248, stk. 4", "A20250129829", "56", 0⟩, ⟨"§ 260, stk. 3", "A20250129829", "56", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 160 a", "A20260064129", "108", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.A20250101629
