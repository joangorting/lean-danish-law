import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20250174129

namespace DkLaw.C.A20260002329
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 2 a, stk. 1", "A20250129429", "78", 2⟩, ⟨"§ 2 a, stk. 2", "A20250129429", "78", 3⟩, ⟨"§ 2 a, stk. 5", "A20250129429", "78", 3⟩, ⟨"§ 2 a, stk. 5", "A20250129429", "79", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250174129_0 : List ExtParaRef := [⟨"§ 6 c", "A20250174129", "9", 2⟩, ⟨"§ 6 c", "A20250174129", "10", 2⟩]
def expectedExtFaults_A20250174129_0 : List ParaFault := []
theorem ext_verified_A20250174129_0 : checkExtParaRefsTo DkLaw.D.A20250174129.law extRefs_A20250174129_0 = expectedExtFaults_A20250174129_0 := by decide +kernel

end DkLaw.C.A20260002329
