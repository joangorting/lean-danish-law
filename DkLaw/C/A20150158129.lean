import DkLaw.Basic
import DkLaw.D.A20190121729
import DkLaw.D.A20240043529
import DkLaw.D.A20260084229

namespace DkLaw.C.A20150158129
open DkLaw

def extRefs_A20190121729_0 : List ExtParaRef := [⟨"§ 14, stk. 3", "A20190121729", "21", 0⟩]
def expectedExtFaults_A20190121729_0 : List ParaFault := []
theorem ext_verified_A20190121729_0 : checkExtParaRefsTo DkLaw.D.A20190121729.law extRefs_A20190121729_0 = expectedExtFaults_A20190121729_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20240043529", "105", 0⟩, ⟨"§ 4, stk. 3", "A20240043529", "106", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "A20260084229", "17", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.A20150158129
