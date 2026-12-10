import DkLaw.Basic
import DkLaw.D.A20190121729
import DkLaw.D.A20240092729
import DkLaw.D.A20260084229

namespace DkLaw.C.A20240164830
open DkLaw

def extRefs_A20190121729_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20190121729", "17", 0⟩]
def expectedExtFaults_A20190121729_0 : List ParaFault := []
theorem ext_verified_A20190121729_0 : checkExtParaRefsTo DkLaw.D.A20190121729.law extRefs_A20190121729_0 = expectedExtFaults_A20190121729_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20240092729", "65", 1⟩, ⟨"§ 3, stk. 1", "A20240092729", "65", 2⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260084229", "28", 1⟩, ⟨"§ 3, stk. 1", "A20260084229", "28", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.A20240164830
