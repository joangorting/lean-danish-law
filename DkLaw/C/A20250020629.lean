import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20190112129
import DkLaw.D.A20210143630
import DkLaw.D.A20250005230
import DkLaw.D.A20250129429
import DkLaw.D.A20260001329
import DkLaw.D.A20260040229
import DkLaw.D.A20260043229

namespace DkLaw.C.A20250020629
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 47, stk. 2", "A20140043329", "8", 1⟩, ⟨"§ 47, stk. 2", "A20140043329", "21", 1⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20190112129_0 : List ExtParaRef := [⟨"§ 39, stk. 1", "A20190112129", "37", 0⟩, ⟨"§ 39, stk. 1", "A20190112129", "9", 0⟩]
def expectedExtFaults_A20190112129_0 : List ParaFault := [⟨"§ 39, stk. 1", "A20190112129 § 37", "missing_para"⟩]
theorem ext_verified_A20190112129_0 : checkExtParaRefsTo DkLaw.D.A20190112129.law extRefs_A20190112129_0 = expectedExtFaults_A20190112129_0 := by decide +kernel

def extRefs_A20210143630_0 : List ExtParaRef := [⟨"§ 28 a, stk. 4", "A20210143630", "2", 0⟩]
def expectedExtFaults_A20210143630_0 : List ParaFault := []
theorem ext_verified_A20210143630_0 : checkExtParaRefsTo DkLaw.D.A20210143630.law extRefs_A20210143630_0 = expectedExtFaults_A20210143630_0 := by decide +kernel

def extRefs_A20250005230_0 : List ExtParaRef := [⟨"§ 31, stk. 3", "A20250005230", "28", 0⟩, ⟨"§ 31, stk. 3", "A20250005230", "30", 0⟩]
def expectedExtFaults_A20250005230_0 : List ParaFault := []
theorem ext_verified_A20250005230_0 : checkExtParaRefsTo DkLaw.D.A20250005230.law extRefs_A20250005230_0 = expectedExtFaults_A20250005230_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 3, stk. 5", "A20250129429", "78", 2⟩, ⟨"§ 6, stk. 1", "A20250129429", "79", 0⟩, ⟨"§ 9, stk. 1", "A20250129429", "79", 0⟩, ⟨"§ 30, stk. 1", "A20250129429", "144", 0⟩, ⟨"§ 30, stk. 1", "A20250129429", "150", 0⟩, ⟨"§ 30, stk. 1", "A20250129429", "152 f", 0⟩, ⟨"§ 30, stk. 1", "A20250129429", "155", 0⟩, ⟨"§ 30, stk. 1", "A20250129429", "157", 0⟩, ⟨"§ 30, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 30, stk. 2", "A20250129429", "152", 0⟩, ⟨"§ 30, stk. 2", "A20250129429", "152 e", 0⟩, ⟨"§ 48, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 48, stk. 1", "A20250129429", "152 e", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 1, stk. 5", "A20260001329", "60", 0⟩, ⟨"§ 43, stk. 6", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 1 a", "A20260040229", "7", 2⟩, ⟨"§ 18, stk. 1", "A20260040229", "135", 1⟩, ⟨"§ 24 c, stk. 1", "A20260040229", "135", 1⟩, ⟨"§ 25, stk. 3", "A20260040229", "7", 3⟩, ⟨"§ 25, stk. 3", "A20260040229", "110", 3⟩, ⟨"§ 25, stk. 3", "A20260040229", "110", 4⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1 a", "A20260043229", "5", 1⟩, ⟨"§ 31, stk. 9", "A20260043229", "5", 1⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.A20250020629
