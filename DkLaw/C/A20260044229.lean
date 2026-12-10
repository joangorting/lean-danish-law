import DkLaw.Basic
import DkLaw.D.A20190112129
import DkLaw.D.A20240025429
import DkLaw.D.A20250105429
import DkLaw.D.A20250129429
import DkLaw.D.A20260066729
import DkLaw.D.A20260070529
import DkLaw.D.A20260098229

namespace DkLaw.C.A20260044229
open DkLaw

def extRefs_A20190112129_0 : List ExtParaRef := [⟨"§ 76, stk. 2", "A20190112129", "10", 2⟩]
def expectedExtFaults_A20190112129_0 : List ParaFault := []
theorem ext_verified_A20190112129_0 : checkExtParaRefsTo DkLaw.D.A20190112129.law extRefs_A20190112129_0 = expectedExtFaults_A20190112129_0 := by decide +kernel

def extRefs_A20240025429_0 : List ExtParaRef := [⟨"§ 72, stk. 4", "A20240025429", "47", 0⟩]
def expectedExtFaults_A20240025429_0 : List ParaFault := []
theorem ext_verified_A20240025429_0 : checkExtParaRefsTo DkLaw.D.A20240025429.law extRefs_A20240025429_0 = expectedExtFaults_A20240025429_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 72, stk. 2", "A20250105429", "7", 0⟩, ⟨"§ 80 b", "A20250105429", "7", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 79, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 79, stk. 1", "A20250129429", "152 e", 0⟩, ⟨"§ 79, stk. 1", "A20250129429", "152 f", 0⟩, ⟨"§ 82, stk. 8", "A20250129429", "23", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 68, stk. 1", "A20260066729", "48", 1⟩, ⟨"§ 68, stk. 1", "A20260066729", "48", 2⟩, ⟨"§ 68, stk. 1", "A20260066729", "48", 3⟩, ⟨"§ 68, stk. 1", "A20260066729", "48", 4⟩, ⟨"§ 68, stk. 1", "A20260066729", "48", 5⟩, ⟨"§ 68, stk. 1", "A20260066729", "88", 0⟩, ⟨"§ 72, stk. 3", "A20260066729", "34 a", 1⟩, ⟨"§ 72, stk. 5", "A20260066729", "34 a", 2⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

def extRefs_A20260070529_0 : List ExtParaRef := [⟨"§ 10, stk. 4", "A20260070529", "33", 0⟩]
def expectedExtFaults_A20260070529_0 : List ParaFault := []
theorem ext_verified_A20260070529_0 : checkExtParaRefsTo DkLaw.D.A20260070529.law extRefs_A20260070529_0 = expectedExtFaults_A20260070529_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 3 a, stk. 1", "A20260098229", "1 a", 2⟩, ⟨"§ 3 a, stk. 2", "A20260098229", "1 a", 2⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.A20260044229
