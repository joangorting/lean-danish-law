import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20240104029
import DkLaw.D.A20260066729

namespace DkLaw.C.A20200037429
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 9, stk. 3", "A20210128429", "20", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 5, stk. 3", "A20240104029", "4", 1⟩, ⟨"§ 5, stk. 3", "A20240104029", "4", 2⟩, ⟨"§ 5, stk. 3", "A20240104029", "4 a", 0⟩, ⟨"§ 5, stk. 3", "A20240104029", "8", 0⟩, ⟨"§ 5, stk. 3", "A20240104029", "18 a", 0⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260066729", "55", 1⟩, ⟨"§ 3, stk. 4", "A20260066729", "15", 0⟩, ⟨"§ 3, stk. 5", "A20260066729", "4", 2⟩, ⟨"§ 3, stk. 5", "A20260066729", "48", 6⟩, ⟨"§ 8, stk. 1", "A20260066729", "55", 0⟩, ⟨"§ 8, stk. 2", "A20260066729", "58 a", 0⟩, ⟨"§ 8, stk. 5", "A20260066729", "49", 1⟩, ⟨"§ 9, stk. 1", "A20260066729", "55", 0⟩, ⟨"§ 9, stk. 1", "A20260066729", "48", 1⟩, ⟨"§ 9, stk. 1", "A20260066729", "48", 2⟩, ⟨"§ 9, stk. 1", "A20260066729", "48", 3⟩, ⟨"§ 11, stk. 1", "A20260066729", "55", 0⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

end DkLaw.C.A20200037429
