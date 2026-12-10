import DkLaw.Basic
import DkLaw.D.A20240103129
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.A20250125329
open DkLaw

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20240103129", "2", 2⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 24, stk. 5", "A20250129429", "144", 0⟩, ⟨"§ 24, stk. 5", "A20250129429", "150", 0⟩, ⟨"§ 24, stk. 5", "A20250129429", "152", 0⟩, ⟨"§ 24, stk. 5", "A20250129429", "155", 0⟩, ⟨"§ 24, stk. 5", "A20250129429", "157", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 32 a, stk. 2", "A20250129829", "834", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20250125329
