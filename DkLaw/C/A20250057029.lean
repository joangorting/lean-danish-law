import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260070529

namespace DkLaw.C.A20250057029
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 148, stk. 6", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 35, stk. 4", "A20250129429", "78", 0⟩, ⟨"§ 89 b, stk. 2", "A20250129429", "152", 0⟩, ⟨"§ 89 b, stk. 2", "A20250129429", "152 a", 0⟩, ⟨"§ 144 a, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 144 a, stk. 1", "A20250129429", "152 a", 0⟩, ⟨"§ 144 a, stk. 2", "A20250129429", "152", 0⟩, ⟨"§ 144 a, stk. 2", "A20250129429", "152 a", 0⟩, ⟨"§ 147 a, stk. 4", "A20250129429", "152", 0⟩, ⟨"§ 147 a, stk. 4", "A20250129429", "152 e", 0⟩, ⟨"§ 150, stk. 19", "A20250129429", "78", 3⟩, ⟨"§ 150 b, stk. 4", "A20250129429", "78", 3⟩, ⟨"§ 150 d", "A20250129429", "7", 0⟩, ⟨"§ 150 d", "A20250129429", "10", 0⟩, ⟨"§ 150 d", "A20250129429", "10 a", 0⟩, ⟨"§ 150 d", "A20250129429", "10 b", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 140, stk. 3", "A20250129829", "1018", 0⟩, ⟨"§ 149, stk. 18", "A20250129829", "834", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260070529_0 : List ExtParaRef := [⟨"§ 40 d, stk. 6", "A20260070529", "33", 0⟩]
def expectedExtFaults_A20260070529_0 : List ParaFault := []
theorem ext_verified_A20260070529_0 : checkExtParaRefsTo DkLaw.D.A20260070529.law extRefs_A20260070529_0 = expectedExtFaults_A20260070529_0 := by decide +kernel

end DkLaw.C.A20250057029
