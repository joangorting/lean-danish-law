import DkLaw.Basic
import DkLaw.D.A20250030729
import DkLaw.D.A20260028529
import DkLaw.D.B20090076305

namespace DkLaw.C.B20210163405
open DkLaw

def extRefs_A20250030729_0 : List ExtParaRef := [⟨"§ 20, stk. 3", "A20250030729", "17", 0⟩]
def expectedExtFaults_A20250030729_0 : List ParaFault := []
theorem ext_verified_A20250030729_0 : checkExtParaRefsTo DkLaw.D.A20250030729.law extRefs_A20250030729_0 = expectedExtFaults_A20250030729_0 := by decide +kernel

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20260028529", "49 b", 0⟩, ⟨"§ 20, stk. 1", "A20260028529", "50 c", 9⟩, ⟨"§ 37, stk. 1", "A20260028529", "50 c", 1⟩, ⟨"Indledning (hjemmel)", "A20260028529", "7", 4⟩, ⟨"Indledning (hjemmel)", "A20260028529", "50", 1⟩, ⟨"Indledning (hjemmel)", "A20260028529", "50 d", 1⟩, ⟨"Indledning (hjemmel)", "A20260028529", "50 d", 3⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

def extRefs_B20090076305_0 : List ExtParaRef := [⟨"§ 17, stk. 2", "B20090076305", "6", 2⟩, ⟨"§ 17, stk. 4", "B20090076305", "6", 1⟩, ⟨"§ 17, stk. 4", "B20090076305", "6", 3⟩, ⟨"§ 21, stk. 1", "B20090076305", "13", 2⟩]
def expectedExtFaults_B20090076305_0 : List ParaFault := []
theorem ext_verified_B20090076305_0 : checkExtParaRefsTo DkLaw.D.B20090076305.law extRefs_B20090076305_0 = expectedExtFaults_B20090076305_0 := by decide +kernel

end DkLaw.C.B20210163405
