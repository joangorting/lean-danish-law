import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260095329

namespace DkLaw.C.B20250032405
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250129429", "291", 1⟩, ⟨"§ 1, stk. 1", "A20250129429", "293", 0⟩, ⟨"§ 1, stk. 1", "A20250129429", "171", 0⟩, ⟨"§ 1, stk. 1", "A20250129429", "174", 0⟩, ⟨"§ 1, stk. 1", "A20250129429", "222", 1⟩, ⟨"§ 1, stk. 1", "A20250129429", "225", 0⟩, ⟨"§ 1, stk. 1", "A20250129429", "119", 1⟩, ⟨"§ 1, stk. 1", "A20250129429", "119 b", 0⟩, ⟨"§ 1, stk. 1", "A20250129429", "244", 0⟩, ⟨"§ 1, stk. 1", "A20250129429", "213", 0⟩, ⟨"§ 1, stk. 1", "A20250129429", "261", 3⟩, ⟨"§ 1, stk. 2", "A20250129429", "74 a", 0⟩, ⟨"§ 2", "A20250129429", "70", 0⟩, ⟨"§ 2", "A20250129429", "68", 0⟩, ⟨"§ 2", "A20250129429", "69", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250129829", "722", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260095329", "59", 1⟩, ⟨"§ 1, stk. 1", "A20260095329", "59", 2⟩, ⟨"§ 1, stk. 1", "A20260095329", "59", 3⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20250032405
