import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260042029
import DkLaw.D.A20260062429
import DkLaw.D.A20260070029

namespace DkLaw.C.A20260038829
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 26 a, stk. 2", "A20250129429", "152", 0⟩, ⟨"§ 26 a, stk. 2", "A20250129429", "152 e", 0⟩, ⟨"§ 26 a, stk. 2", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260042029_0 : List ExtParaRef := [⟨"§ 17, stk. 5", "A20260042029", "23", 0⟩]
def expectedExtFaults_A20260042029_0 : List ParaFault := []
theorem ext_verified_A20260042029_0 : checkExtParaRefsTo DkLaw.D.A20260042029.law extRefs_A20260042029_0 = expectedExtFaults_A20260042029_0 := by decide +kernel

def extRefs_A20260062429_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20260062429", "61", 0⟩, ⟨"§ 25, stk. 1", "A20260062429", "70", 2⟩]
def expectedExtFaults_A20260062429_0 : List ParaFault := []
theorem ext_verified_A20260062429_0 : checkExtParaRefsTo DkLaw.D.A20260062429.law extRefs_A20260062429_0 = expectedExtFaults_A20260062429_0 := by decide +kernel

def extRefs_A20260070029_0 : List ExtParaRef := [⟨"§ 2 c, stk. 2", "A20260070029", "5 b", 0⟩]
def expectedExtFaults_A20260070029_0 : List ParaFault := []
theorem ext_verified_A20260070029_0 : checkExtParaRefsTo DkLaw.D.A20260070029.law extRefs_A20260070029_0 = expectedExtFaults_A20260070029_0 := by decide +kernel

end DkLaw.C.A20260038829
