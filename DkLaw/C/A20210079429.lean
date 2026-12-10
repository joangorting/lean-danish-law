import DkLaw.Basic
import DkLaw.D.A20180021929
import DkLaw.D.A20200128129
import DkLaw.D.A20220034130
import DkLaw.D.A20220144629
import DkLaw.D.A20240043529
import DkLaw.D.A20250125429
import DkLaw.D.A20260020729

namespace DkLaw.C.A20210079429
open DkLaw

def extRefs_A20180021929_0 : List ExtParaRef := [⟨"§ 28, stk. 2", "A20180021929", "17", 0⟩, ⟨"§ 28, stk. 2", "A20180021929", "19", 0⟩]
def expectedExtFaults_A20180021929_0 : List ParaFault := []
theorem ext_verified_A20180021929_0 : checkExtParaRefsTo DkLaw.D.A20180021929.law extRefs_A20180021929_0 = expectedExtFaults_A20180021929_0 := by decide +kernel

def extRefs_A20200128129_0 : List ExtParaRef := [⟨"§ 109, stk. 11", "A20200128129", "3 b", 0⟩]
def expectedExtFaults_A20200128129_0 : List ParaFault := []
theorem ext_verified_A20200128129_0 : checkExtParaRefsTo DkLaw.D.A20200128129.law extRefs_A20200128129_0 = expectedExtFaults_A20200128129_0 := by decide +kernel

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 15, stk. 6", "A20220034130", "58", 0⟩, ⟨"§ 75 b, stk. 3", "A20220034130", "58", 0⟩, ⟨"§ 78, stk. 3", "A20220034130", "83", 0⟩, ⟨"§ 80 a, stk. 3", "A20220034130", "106 a", 2⟩, ⟨"§ 85", "A20220034130", "109", 2⟩, ⟨"§ 85", "A20220034130", "109", 3⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := [⟨"§ 80 a, stk. 3", "A20220034130 § 106 a", "missing_para"⟩]
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

def extRefs_A20220144629_0 : List ExtParaRef := [⟨"§ 58, stk. 3", "A20220144629", "66", 1⟩, ⟨"§ 58, stk. 3", "A20220144629", "66", 2⟩, ⟨"§ 58, stk. 3", "A20220144629", "66", 3⟩, ⟨"§ 58, stk. 3", "A20220144629", "66", 4⟩, ⟨"§ 58, stk. 3", "A20220144629", "66", 5⟩, ⟨"§ 58, stk. 4", "A20220144629", "65", 2⟩, ⟨"§ 69, stk. 1", "A20220144629", "66", 1⟩, ⟨"§ 69, stk. 1", "A20220144629", "66", 2⟩, ⟨"§ 69, stk. 1", "A20220144629", "66", 3⟩, ⟨"§ 69, stk. 1", "A20220144629", "66", 4⟩, ⟨"§ 69, stk. 1", "A20220144629", "66", 5⟩]
def expectedExtFaults_A20220144629_0 : List ParaFault := []
theorem ext_verified_A20220144629_0 : checkExtParaRefsTo DkLaw.D.A20220144629.law extRefs_A20220144629_0 = expectedExtFaults_A20220144629_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 75 b, stk. 6", "A20240043529", "103", 2⟩, ⟨"§ 75 b, stk. 6", "A20240043529", "114", 0⟩, ⟨"§ 75 b, stk. 6", "A20240043529", "118", 0⟩, ⟨"§ 75 b, stk. 6", "A20240043529", "122", 0⟩, ⟨"§ 77, stk. 6", "A20240043529", "103", 2⟩, ⟨"§ 77, stk. 6", "A20240043529", "104", 1⟩, ⟨"§ 77, stk. 6", "A20240043529", "104", 2⟩, ⟨"§ 77, stk. 6", "A20240043529", "104", 5⟩, ⟨"§ 77, stk. 6", "A20240043529", "113", 0⟩, ⟨"§ 77, stk. 6", "A20240043529", "120", 0⟩, ⟨"§ 77, stk. 6", "A20240043529", "122", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20250125429_0 : List ExtParaRef := [⟨"§ 75 a, stk. 2", "A20250125429", "89", 2⟩]
def expectedExtFaults_A20250125429_0 : List ParaFault := []
theorem ext_verified_A20250125429_0 : checkExtParaRefsTo DkLaw.D.A20250125429.law extRefs_A20250125429_0 = expectedExtFaults_A20250125429_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 75 a, stk. 2", "A20260020729", "165", 1⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.A20210079429
