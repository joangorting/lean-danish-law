import DkLaw.Basic
import DkLaw.D.A20250108029
import DkLaw.D.A20250125029

namespace DkLaw.C.B20240086405
open DkLaw

def extRefs_A20250108029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250108029", "11", 0⟩]
def expectedExtFaults_A20250108029_0 : List ParaFault := []
theorem ext_verified_A20250108029_0 : checkExtParaRefsTo DkLaw.D.A20250108029.law extRefs_A20250108029_0 = expectedExtFaults_A20250108029_0 := by decide +kernel

def extRefs_A20250125029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250125029", "19", 6⟩, ⟨"Indledning (hjemmel)", "A20250125029", "19", 8⟩]
def expectedExtFaults_A20250125029_0 : List ParaFault := []
theorem ext_verified_A20250125029_0 : checkExtParaRefsTo DkLaw.D.A20250125029.law extRefs_A20250125029_0 = expectedExtFaults_A20250125029_0 := by decide +kernel

end DkLaw.C.B20240086405
