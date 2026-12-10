import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20260064129
import DkLaw.D.A20260097029

namespace DkLaw.C.B20060138705
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 7, stk. 3", "A20210128429", "7", 0⟩, ⟨"§ 7, stk. 3", "A20210128429", "8 a", 1⟩, ⟨"§ 7, stk. 3", "A20210128429", "8 a", 2⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260064129", "108", 0⟩, ⟨"§ 9", "A20260064129", "108", 0⟩, ⟨"§ 10, stk. 1", "A20260064129", "108", 0⟩, ⟨"§ 10, stk. 3", "A20260064129", "108", 0⟩, ⟨"§ 11, stk. 1", "A20260064129", "108", 0⟩, ⟨"§ 11, stk. 1", "A20260064129", "12", 0⟩, ⟨"§ 12, stk. 2", "A20260064129", "108", 0⟩, ⟨"§ 14, stk. 2", "A20260064129", "108", 0⟩, ⟨"§ 15, stk. 1", "A20260064129", "108", 0⟩, ⟨"§ 15, stk. 2", "A20260064129", "108", 0⟩, ⟨"§ 16, stk. 1", "A20260064129", "108", 2⟩, ⟨"§ 16, stk. 2", "A20260064129", "108", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 7, stk. 7", "A20260097029", "49", 2⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B20060138705
