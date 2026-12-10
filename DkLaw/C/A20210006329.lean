import DkLaw.Basic
import DkLaw.D.A20080047730
import DkLaw.D.A20190093529
import DkLaw.D.A20250122129
import DkLaw.D.A20250124229
import DkLaw.D.A20260001329
import DkLaw.D.A20260046529
import DkLaw.D.A20260054429

namespace DkLaw.C.A20210006329
open DkLaw

def extRefs_A20080047730_0 : List ExtParaRef := [⟨"§ 14, stk. 2", "A20080047730", "7", 0⟩, ⟨"§ 17 e, stk. 4", "A20080047730", "11", 2⟩, ⟨"§ 17 e, stk. 8", "A20080047730", "8", 0⟩, ⟨"§ 17 e, stk. 9", "A20080047730", "1", 2⟩]
def expectedExtFaults_A20080047730_0 : List ParaFault := []
theorem ext_verified_A20080047730_0 : checkExtParaRefsTo DkLaw.D.A20080047730.law extRefs_A20080047730_0 = expectedExtFaults_A20080047730_0 := by decide +kernel

def extRefs_A20190093529_0 : List ExtParaRef := [⟨"§ 23, stk. 1", "A20190093529", "11", 0⟩, ⟨"§ 24, stk. 2", "A20190093529", "7", 0⟩, ⟨"§ 24, stk. 3", "A20190093529", "7", 0⟩, ⟨"§ 24 a, stk. 1", "A20190093529", "7 a", 0⟩, ⟨"§ 27, stk. 1", "A20190093529", "7", 0⟩, ⟨"§ 27, stk. 2", "A20190093529", "16", 2⟩]
def expectedExtFaults_A20190093529_0 : List ParaFault := [⟨"§ 24 a, stk. 1", "A20190093529 § 7 a", "repealed_para"⟩]
theorem ext_verified_A20190093529_0 : checkExtParaRefsTo DkLaw.D.A20190093529.law extRefs_A20190093529_0 = expectedExtFaults_A20190093529_0 := by decide +kernel

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"§ 14, stk. 2", "A20250122129", "12", 1⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := []
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

def extRefs_A20250124229_0 : List ExtParaRef := [⟨"§ 15, stk. 1", "A20250124229", "6", 0⟩]
def expectedExtFaults_A20250124229_0 : List ParaFault := []
theorem ext_verified_A20250124229_0 : checkExtParaRefsTo DkLaw.D.A20250124229.law extRefs_A20250124229_0 = expectedExtFaults_A20250124229_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 15, stk. 1", "A20260001329", "44", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 15, stk. 1", "A20260046529", "23 l", 10⟩, ⟨"§ 15, stk. 3", "A20260046529", "23 l", 1⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 15, stk. 1", "A20260054429", "37", 10⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.A20210006329
