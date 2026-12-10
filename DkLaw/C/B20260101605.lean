import DkLaw.Basic
import DkLaw.D.A20250099529
import DkLaw.D.A20260097029
import DkLaw.D.B20260003805

namespace DkLaw.C.B20260101605
open DkLaw

def extRefs_A20250099529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250099529", "8", 3⟩]
def expectedExtFaults_A20250099529_0 : List ParaFault := []
theorem ext_verified_A20250099529_0 : checkExtParaRefsTo DkLaw.D.A20250099529.law extRefs_A20250099529_0 = expectedExtFaults_A20250099529_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260097029", "29", 3⟩, ⟨"Indledning (hjemmel)", "A20260097029", "32 a", 2⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

def extRefs_B20260003805_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "B20260003805", "10", 0⟩]
def expectedExtFaults_B20260003805_0 : List ParaFault := []
theorem ext_verified_B20260003805_0 : checkExtParaRefsTo DkLaw.D.B20260003805.law extRefs_B20260003805_0 = expectedExtFaults_B20260003805_0 := by decide +kernel

end DkLaw.C.B20260101605
