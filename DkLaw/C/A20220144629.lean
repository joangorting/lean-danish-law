import DkLaw.Basic
import DkLaw.D.A20160019329
import DkLaw.D.A20220034130
import DkLaw.D.A20250129829
import DkLaw.D.A20260020729
import DkLaw.D.A20260028529

namespace DkLaw.C.A20220144629
open DkLaw

def extRefs_A20160019329_0 : List ExtParaRef := [⟨"§ 7", "A20160019329", "36", 0⟩]
def expectedExtFaults_A20160019329_0 : List ParaFault := []
theorem ext_verified_A20160019329_0 : checkExtParaRefsTo DkLaw.D.A20160019329.law extRefs_A20160019329_0 = expectedExtFaults_A20160019329_0 := by decide +kernel

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 31, stk. 1", "A20220034130", "146", 0⟩, ⟨"§ 31, stk. 4", "A20220034130", "146", 0⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := []
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20250129829", "344", 0⟩, ⟨"§ 81, stk. 5", "A20250129829", "344", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20260020729", "56", 0⟩, ⟨"§ 1, stk. 4", "A20260020729", "56", 0⟩, ⟨"§ 1, stk. 4", "A20260020729", "143 r", 0⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20260028529", "12", 4⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := [⟨"§ 6, stk. 2", "A20260028529 § 12, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

end DkLaw.C.A20220144629
