import DkLaw.Basic
import DkLaw.D.A20240046029
import DkLaw.D.A20250150029

namespace DkLaw.C.B20220039105
open DkLaw

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 9", "A20240046029", "1", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250150029", "8 v", 9⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.B20220039105
