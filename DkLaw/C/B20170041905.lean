import DkLaw.Basic
import DkLaw.D.A20240046029
import DkLaw.D.A20260097029

namespace DkLaw.C.B20170041905
open DkLaw

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 8", "A20240046029", "55", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 13", "A20260097029", "50", 0⟩, ⟨"Indledning (hjemmel)", "A20260097029", "47", 2⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B20170041905
