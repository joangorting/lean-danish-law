import DkLaw.Basic
import DkLaw.D.A20190121729
import DkLaw.D.A20200011429
import DkLaw.D.A20240092729
import DkLaw.D.A20260084229

namespace DkLaw.C.B20210107705
open DkLaw

def extRefs_A20190121729_0 : List ExtParaRef := [⟨"§ 19, stk. 5", "A20190121729", "69", 0⟩, ⟨"§ 30", "A20190121729", "69", 0⟩]
def expectedExtFaults_A20190121729_0 : List ParaFault := []
theorem ext_verified_A20190121729_0 : checkExtParaRefsTo DkLaw.D.A20190121729.law extRefs_A20190121729_0 = expectedExtFaults_A20190121729_0 := by decide +kernel

def extRefs_A20200011429_0 : List ExtParaRef := [⟨"§ 4, stk. 4", "A20200011429", "10", 0⟩, ⟨"§ 39, stk. 1", "A20200011429", "9", 2⟩, ⟨"§ 39, stk. 1", "A20200011429", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20200011429", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20200011429", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20200011429", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20200011429", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20200011429", "9", 4⟩]
def expectedExtFaults_A20200011429_0 : List ParaFault := []
theorem ext_verified_A20200011429_0 : checkExtParaRefsTo DkLaw.D.A20200011429.law extRefs_A20200011429_0 = expectedExtFaults_A20200011429_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 3", "A20240092729", "3", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 40", "A20260084229", "21 b", 1⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20210107705
