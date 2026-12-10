import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20210183629
import DkLaw.D.A20240001229
import DkLaw.D.A20240046029
import DkLaw.D.A20250020729
import DkLaw.D.A20250122229
import DkLaw.D.A20260098429

namespace DkLaw.C.A20190093529
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20210128429", "10", 0⟩, ⟨"§ 5, stk. 1", "A20210128429", "12", 0⟩, ⟨"§ 5, stk. 1", "A20210128429", "9", 0⟩, ⟨"§ 10, stk. 3", "A20210128429", "20", 0⟩, ⟨"§ 11, stk. 3", "A20210128429", "20", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20210183629_0 : List ExtParaRef := [⟨"§ 16, stk. 4", "A20210183629", "10", 2⟩, ⟨"§ 16, stk. 4", "A20210183629", "10", 3⟩, ⟨"§ 16, stk. 4", "A20210183629", "13", 1⟩, ⟨"§ 16, stk. 4", "A20210183629", "22 b", 0⟩, ⟨"§ 16, stk. 4", "A20210183629", "22 d", 0⟩]
def expectedExtFaults_A20210183629_0 : List ParaFault := []
theorem ext_verified_A20210183629_0 : checkExtParaRefsTo DkLaw.D.A20210183629.law extRefs_A20210183629_0 = expectedExtFaults_A20210183629_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 17", "A20240001229", "2", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240046029", "1", 0⟩, ⟨"§ 1, stk. 1", "A20240046029", "3", 0⟩, ⟨"§ 1, stk. 1", "A20240046029", "5", 0⟩, ⟨"§ 2, stk. 4", "A20240046029", "1", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20250020729_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "A20250020729", "13", 0⟩]
def expectedExtFaults_A20250020729_0 : List ParaFault := []
theorem ext_verified_A20250020729_0 : checkExtParaRefsTo DkLaw.D.A20250020729.law extRefs_A20250020729_0 = expectedExtFaults_A20250020729_0 := by decide +kernel

def extRefs_A20250122229_0 : List ExtParaRef := [⟨"§ 16, stk. 4", "A20250122229", "40 c", 8⟩, ⟨"§ 16, stk. 4", "A20250122229", "40 c", 9⟩, ⟨"§ 16, stk. 4", "A20250122229", "40 c", 10⟩]
def expectedExtFaults_A20250122229_0 : List ParaFault := []
theorem ext_verified_A20250122229_0 : checkExtParaRefsTo DkLaw.D.A20250122229.law extRefs_A20250122229_0 = expectedExtFaults_A20250122229_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "A20260098429", "23", 0⟩, ⟨"§ 10, stk. 2", "A20260098429", "7", 0⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.A20190093529
