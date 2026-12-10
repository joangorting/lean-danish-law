import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20230151029
import DkLaw.D.A20240001229
import DkLaw.D.A20240046029
import DkLaw.D.A20250020729
import DkLaw.D.A20250122229
import DkLaw.D.A20250150029
import DkLaw.D.A20260096429
import DkLaw.D.A20260098429

namespace DkLaw.C.A20190013229
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 5 a, stk. 1", "A20210128429", "20", 0⟩, ⟨"§ 6, stk. 2", "A20210128429", "20", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20230151029_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20230151029", "3", 1⟩, ⟨"§ 6, stk. 2", "A20230151029", "35", 1⟩, ⟨"§ 9, stk. 1", "A20230151029", "35", 1⟩, ⟨"§ 9, stk. 1", "A20230151029", "2", 2⟩, ⟨"§ 9, stk. 1", "A20230151029", "3", 1⟩]
def expectedExtFaults_A20230151029_0 : List ParaFault := []
theorem ext_verified_A20230151029_0 : checkExtParaRefsTo DkLaw.D.A20230151029.law extRefs_A20230151029_0 = expectedExtFaults_A20230151029_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 6 a, stk. 2", "A20240001229", "2", 0⟩, ⟨"§ 10, stk. 6", "A20240001229", "2", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 6, stk. 5", "A20240046029", "4", 0⟩, ⟨"§ 6 a, stk. 4", "A20240046029", "1", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20250020729_0 : List ExtParaRef := [⟨"§ 6 a, stk. 4", "A20250020729", "1", 0⟩]
def expectedExtFaults_A20250020729_0 : List ParaFault := []
theorem ext_verified_A20250020729_0 : checkExtParaRefsTo DkLaw.D.A20250020729.law extRefs_A20250020729_0 = expectedExtFaults_A20250020729_0 := by decide +kernel

def extRefs_A20250122229_0 : List ExtParaRef := [⟨"§ 4, stk. 8", "A20250122229", "44 a", 0⟩, ⟨"§ 5, stk. 2", "A20250122229", "21", 2⟩, ⟨"§ 5, stk. 3", "A20250122229", "40 c", 0⟩, ⟨"§ 5, stk. 4", "A20250122229", "24", 5⟩, ⟨"§ 5, stk. 4", "A20250122229", "23", 0⟩, ⟨"§ 5, stk. 4", "A20250122229", "22", 0⟩, ⟨"§ 5, stk. 4", "A20250122229", "21", 0⟩, ⟨"§ 5, stk. 4", "A20250122229", "38", 0⟩, ⟨"§ 5, stk. 4", "A20250122229", "27", 0⟩, ⟨"§ 5, stk. 4", "A20250122229", "40 c", 0⟩, ⟨"§ 5, stk. 5", "A20250122229", "24", 5⟩, ⟨"§ 5, stk. 5", "A20250122229", "27", 0⟩, ⟨"§ 5, stk. 6", "A20250122229", "24", 5⟩, ⟨"§ 5, stk. 8", "A20250122229", "24", 5⟩, ⟨"§ 10, stk. 3", "A20250122229", "24", 5⟩, ⟨"§ 10, stk. 10", "A20250122229", "24", 0⟩]
def expectedExtFaults_A20250122229_0 : List ParaFault := []
theorem ext_verified_A20250122229_0 : checkExtParaRefsTo DkLaw.D.A20250122229.law extRefs_A20250122229_0 = expectedExtFaults_A20250122229_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20250150029", "16", 9⟩, ⟨"§ 4, stk. 3", "A20250150029", "16 a", 5⟩, ⟨"§ 5, stk. 2", "A20250150029", "15 j", 0⟩, ⟨"§ 5, stk. 2", "A20250150029", "15 n", 0⟩, ⟨"§ 5, stk. 2", "A20250150029", "16", 9⟩, ⟨"§ 5, stk. 2", "A20250150029", "16 a", 5⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := [⟨"§ 5, stk. 2", "A20250150029 § 15 n", "repealed_para"⟩]
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260096429_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20260096429", "34", 0⟩]
def expectedExtFaults_A20260096429_0 : List ParaFault := []
theorem ext_verified_A20260096429_0 : checkExtParaRefsTo DkLaw.D.A20260096429.law extRefs_A20260096429_0 = expectedExtFaults_A20260096429_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 6 a, stk. 4", "A20260098429", "1", 0⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.A20190013229
