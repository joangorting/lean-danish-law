import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20190112129
import DkLaw.D.A20200014529
import DkLaw.D.A20250129829
import DkLaw.D.A20260001329

namespace DkLaw.C.A20240115029
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 15 a, stk. 2", "A20140043329", "13", 1⟩, ⟨"§ 21 a, stk. 1", "A20140043329", "13", 1⟩, ⟨"§ 21 a, stk. 2", "A20140043329", "13", 1⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20190112129_0 : List ExtParaRef := [⟨"§ 17 b", "A20190112129", "10", 0⟩, ⟨"§ 18, stk. 1", "A20190112129", "9", 0⟩, ⟨"§ 19, stk. 1", "A20190112129", "10", 0⟩]
def expectedExtFaults_A20190112129_0 : List ParaFault := []
theorem ext_verified_A20190112129_0 : checkExtParaRefsTo DkLaw.D.A20190112129.law extRefs_A20190112129_0 = expectedExtFaults_A20190112129_0 := by decide +kernel

def extRefs_A20200014529_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20200014529", "8", 0⟩, ⟨"§ 13, stk. 1", "A20200014529", "13", 0⟩, ⟨"§ 13, stk. 1", "A20200014529", "15", 0⟩]
def expectedExtFaults_A20200014529_0 : List ParaFault := []
theorem ext_verified_A20200014529_0 : checkExtParaRefsTo DkLaw.D.A20200014529.law extRefs_A20200014529_0 = expectedExtFaults_A20200014529_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 13, stk. 2", "A20250129829", "832", 1⟩, ⟨"§ 18 a, stk. 3", "A20250129829", "794", 0⟩, ⟨"§ 24 b, stk. 1", "A20250129829", "251", 0⟩, ⟨"§ 24 b, stk. 2", "A20250129829", "252", 3⟩, ⟨"§ 24 b, stk. 2", "A20250129829", "252", 4⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.A20240115029
