import DkLaw.Basic
import DkLaw.D.A19800042829
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.A20060022529
open DkLaw

def extRefs_A19800042829_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A19800042829", "4", 1⟩]
def expectedExtFaults_A19800042829_0 : List ParaFault := []
theorem ext_verified_A19800042829_0 : checkExtParaRefsTo DkLaw.D.A19800042829.law extRefs_A19800042829_0 = expectedExtFaults_A19800042829_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20250129429", "68", 0⟩, ⟨"§ 4, stk. 1", "A20250129429", "70", 0⟩, ⟨"§ 24 a, stk. 1", "A20250129429", "68", 0⟩, ⟨"§ 24 a, stk. 1", "A20250129429", "70", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 36, stk. 3", "A20250129829", "930", 0⟩, ⟨"§ 36, stk. 3", "A20250129829", "926", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20060022529
