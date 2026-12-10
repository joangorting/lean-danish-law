import DkLaw.Basic
import DkLaw.D.A20150123729
import DkLaw.D.A20220034130
import DkLaw.D.A20260028529

namespace DkLaw.C.A20250099629
open DkLaw

def extRefs_A20150123729_0 : List ExtParaRef := [⟨"§ 7", "A20150123729", "54", 1⟩, ⟨"§ 8, stk. 1", "A20150123729", "37", 0⟩]
def expectedExtFaults_A20150123729_0 : List ParaFault := []
theorem ext_verified_A20150123729_0 : checkExtParaRefsTo DkLaw.D.A20150123729.law extRefs_A20150123729_0 = expectedExtFaults_A20150123729_0 := by decide +kernel

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "A20220034130", "43", 0⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := []
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 44, stk. 3", "A20260028529", "40", 4⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

end DkLaw.C.A20250099629
