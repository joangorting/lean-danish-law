import DkLaw.Basic
import DkLaw.D.A20190121729
import DkLaw.D.A20200011429
import DkLaw.D.A20240092729

namespace DkLaw.C.B20220013105
open DkLaw

def extRefs_A20190121729_0 : List ExtParaRef := [⟨"§ 8, stk. 3", "A20190121729", "69", 0⟩]
def expectedExtFaults_A20190121729_0 : List ParaFault := []
theorem ext_verified_A20190121729_0 : checkExtParaRefsTo DkLaw.D.A20190121729.law extRefs_A20190121729_0 = expectedExtFaults_A20190121729_0 := by decide +kernel

def extRefs_A20200011429_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20200011429", "9", 2⟩, ⟨"Indledning (hjemmel)", "A20200011429", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20200011429", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20200011429", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20200011429", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20200011429", "9", 4⟩]
def expectedExtFaults_A20200011429_0 : List ParaFault := []
theorem ext_verified_A20200011429_0 : checkExtParaRefsTo DkLaw.D.A20200011429.law extRefs_A20200011429_0 = expectedExtFaults_A20200011429_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 2", "A20240092729", "3", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.B20220013105
