import DkLaw.Basic
import DkLaw.D.A20190042629
import DkLaw.D.A20240001229
import DkLaw.D.A20240046029
import DkLaw.D.A20250047729
import DkLaw.D.A20250122229
import DkLaw.D.A20260098429

namespace DkLaw.C.A20250044629
open DkLaw

def extRefs_A20190042629_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20190042629", "1", 2⟩, ⟨"§ 2, stk. 3", "A20190042629", "1", 3⟩, ⟨"§ 7, stk. 1", "A20190042629", "1", 2⟩, ⟨"§ 7, stk. 1", "A20190042629", "1", 3⟩]
def expectedExtFaults_A20190042629_0 : List ParaFault := []
theorem ext_verified_A20190042629_0 : checkExtParaRefsTo DkLaw.D.A20190042629.law extRefs_A20190042629_0 = expectedExtFaults_A20190042629_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240001229", "2", 0⟩, ⟨"§ 1, stk. 4", "A20240001229", "2", 0⟩, ⟨"§ 3, stk. 1", "A20240001229", "2", 0⟩, ⟨"§ 4, stk. 2", "A20240001229", "2", 0⟩, ⟨"§ 4 a", "A20240001229", "2", 0⟩, ⟨"§ 9 a, stk. 1", "A20240001229", "2", 0⟩, ⟨"§ 9 a, stk. 2", "A20240001229", "2", 0⟩, ⟨"§ 9 a, stk. 3", "A20240001229", "2", 0⟩, ⟨"§ 11, stk. 2", "A20240001229", "6", 0⟩, ⟨"§ 11, stk. 2", "A20240001229", "5", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20240046029", "1", 0⟩, ⟨"§ 2, stk. 3", "A20240046029", "2", 0⟩, ⟨"§ 7, stk. 1", "A20240046029", "1", 0⟩, ⟨"§ 7, stk. 1", "A20240046029", "2", 0⟩, ⟨"§ 12, stk. 2", "A20240046029", "2", 1⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20250047729_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20250047729", "20 j", 0⟩, ⟨"§ 2, stk. 2", "A20250047729", "20 k", 0⟩, ⟨"§ 4, stk. 2", "A20250047729", "27 d", 0⟩, ⟨"§ 4 a", "A20250047729", "4", 0⟩, ⟨"§ 4 a", "A20250047729", "20 j", 0⟩, ⟨"§ 5, stk. 1", "A20250047729", "20 k", 0⟩, ⟨"§ 6 a", "A20250047729", "6", 0⟩, ⟨"§ 6 a", "A20250047729", "20 j", 0⟩, ⟨"§ 7, stk. 1", "A20250047729", "1", 0⟩, ⟨"§ 8, stk. 1", "A20250047729", "1", 0⟩, ⟨"§ 9 a, stk. 1", "A20250047729", "20 g", 1⟩, ⟨"§ 9 a, stk. 2", "A20250047729", "20 g", 1⟩, ⟨"§ 9 a, stk. 2", "A20250047729", "20 i", 2⟩, ⟨"§ 9 a, stk. 3", "A20250047729", "20 l", 0⟩, ⟨"§ 9 a, stk. 3", "A20250047729", "20 j", 0⟩, ⟨"§ 9 a, stk. 3", "A20250047729", "20 k", 0⟩, ⟨"§ 9 a, stk. 3", "A20250047729", "20 l", 3⟩, ⟨"§ 10, stk. 1", "A20250047729", "21", 2⟩, ⟨"§ 12, stk. 1", "A20250047729", "20 j", 0⟩, ⟨"§ 12, stk. 2", "A20250047729", "21", 2⟩]
def expectedExtFaults_A20250047729_0 : List ParaFault := []
theorem ext_verified_A20250047729_0 : checkExtParaRefsTo DkLaw.D.A20250047729.law extRefs_A20250047729_0 = expectedExtFaults_A20250047729_0 := by decide +kernel

def extRefs_A20250122229_0 : List ExtParaRef := [⟨"§ 9 a, stk. 1", "A20250122229", "3", 0⟩]
def expectedExtFaults_A20250122229_0 : List ParaFault := []
theorem ext_verified_A20250122229_0 : checkExtParaRefsTo DkLaw.D.A20250122229.law extRefs_A20250122229_0 = expectedExtFaults_A20250122229_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20260098429", "1", 0⟩, ⟨"§ 2, stk. 3", "A20260098429", "2", 0⟩, ⟨"§ 7, stk. 1", "A20260098429", "1", 0⟩, ⟨"§ 7, stk. 1", "A20260098429", "2", 0⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.A20250044629
