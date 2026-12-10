import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20240046029
import DkLaw.D.A20250060329
import DkLaw.D.A20260097029

namespace DkLaw.C.A20220130629
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20210128429", "7", 1⟩, ⟨"§ 2, stk. 1", "A20210128429", "7", 6⟩, ⟨"§ 2, stk. 2", "A20210128429", "7", 1⟩, ⟨"§ 2, stk. 2", "A20210128429", "7", 6⟩, ⟨"§ 2, stk. 3", "A20210128429", "7", 1⟩, ⟨"§ 2, stk. 3", "A20210128429", "7", 3⟩, ⟨"§ 2, stk. 4", "A20210128429", "7", 6⟩, ⟨"§ 2, stk. 5", "A20210128429", "20", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240046029", "1", 0⟩, ⟨"§ 1, stk. 2", "A20240046029", "1", 0⟩, ⟨"§ 1, stk. 5", "A20240046029", "48 e", 0⟩, ⟨"§ 1, stk. 5", "A20240046029", "48 f", 0⟩, ⟨"§ 4", "A20240046029", "60", 0⟩, ⟨"§ 4", "A20240046029", "62", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20250060329_0 : List ExtParaRef := [⟨"§ 5", "A20250060329", "4", 0⟩]
def expectedExtFaults_A20250060329_0 : List ParaFault := []
theorem ext_verified_A20250060329_0 : checkExtParaRefsTo DkLaw.D.A20250060329.law extRefs_A20250060329_0 = expectedExtFaults_A20250060329_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260097029", "1 a", 0⟩, ⟨"§ 1, stk. 2", "A20260097029", "1 a", 0⟩, ⟨"§ 1, stk. 4", "A20260097029", "1 a", 0⟩, ⟨"§ 2, stk. 2", "A20260097029", "1 a", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.A20220130629
