import DkLaw.Basic
import DkLaw.D.A20230063929
import DkLaw.D.A20240043529
import DkLaw.D.A20240092729

namespace DkLaw.C.A20150153229
open DkLaw

def extRefs_A20230063929_0 : List ExtParaRef := [⟨"§ 13, stk. 4", "A20230063929", "34", 0⟩, ⟨"§ 13, stk. 4", "A20230063929", "35", 0⟩]
def expectedExtFaults_A20230063929_0 : List ParaFault := []
theorem ext_verified_A20230063929_0 : checkExtParaRefsTo DkLaw.D.A20230063929.law extRefs_A20230063929_0 = expectedExtFaults_A20230063929_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20240043529", "105", 0⟩, ⟨"§ 7, stk. 2", "A20240043529", "106", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20240092729", "24", 0⟩, ⟨"§ 13, stk. 2", "A20240092729", "24", 0⟩, ⟨"§ 16", "A20240092729", "74", 2⟩, ⟨"§ 16", "A20240092729", "74", 3⟩, ⟨"§ 16", "A20240092729", "92", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.A20150153229
