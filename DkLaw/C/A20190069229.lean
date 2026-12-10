import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20250129429
import DkLaw.D.A20260001329

namespace DkLaw.C.A20190069229
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 13, stk. 1", "A20210112229", "7", 0⟩, ⟨"§ 18, stk. 3", "A20210112229", "6", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 13, stk. 3", "A20250129429", "78", 2⟩, ⟨"§ 14, stk. 1", "A20250129429", "78", 2⟩, ⟨"§ 15 a, stk. 2", "A20250129429", "78", 2⟩, ⟨"§ 31, stk. 5", "A20250129429", "152", 0⟩, ⟨"§ 31, stk. 5", "A20250129429", "152 c", 0⟩, ⟨"§ 31, stk. 5", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 10, stk. 3", "A20260001329", "64", 0⟩, ⟨"§ 10, stk. 3", "A20260001329", "64 a", 0⟩, ⟨"§ 37, stk. 7", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.A20190069229
