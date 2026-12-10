import DkLaw.Basic
import DkLaw.D.A20240104029
import DkLaw.D.A20250122829
import DkLaw.D.A20250129429

namespace DkLaw.C.A20200188029
open DkLaw

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20240104029", "2", 0⟩, ⟨"§ 9, stk. 1", "A20240104029", "3", 0⟩, ⟨"§ 9, stk. 2", "A20240104029", "4", 0⟩, ⟨"§ 9, stk. 2", "A20240104029", "8", 0⟩, ⟨"§ 17", "A20240104029", "18", 0⟩, ⟨"§ 17", "A20240104029", "19", 0⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 7, stk. 5", "A20250122829", "31", 2⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 16, stk. 3", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20200188029
