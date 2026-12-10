import DkLaw.Basic
import DkLaw.D.A20230151029
import DkLaw.D.A20240046029
import DkLaw.D.A20240104029
import DkLaw.D.A20260097029

namespace DkLaw.C.A20210025629
open DkLaw

def extRefs_A20230151029_0 : List ExtParaRef := [⟨"§ 4, stk. 7", "A20230151029", "9", 1⟩, ⟨"§ 9, stk. 5", "A20230151029", "87", 0⟩, ⟨"§ 9, stk. 5", "A20230151029", "88", 0⟩, ⟨"§ 9 b, stk. 1", "A20230151029", "87", 0⟩, ⟨"§ 9 b, stk. 1", "A20230151029", "88", 0⟩]
def expectedExtFaults_A20230151029_0 : List ParaFault := []
theorem ext_verified_A20230151029_0 : checkExtParaRefsTo DkLaw.D.A20230151029.law extRefs_A20230151029_0 = expectedExtFaults_A20230151029_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 1, stk. 5", "A20240046029", "1", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 9 c, stk. 2", "A20240104029", "7", 2⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20260097029", "1 a", 0⟩, ⟨"§ 1, stk. 7", "A20260097029", "1 a", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.A20210025629
