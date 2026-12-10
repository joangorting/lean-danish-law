import DkLaw.Basic
import DkLaw.D.A20230039529
import DkLaw.D.A20240046029

namespace DkLaw.C.B19960076005
open DkLaw

def extRefs_A20230039529_0 : List ExtParaRef := [⟨"§ 1", "A20230039529", "53 a", 1⟩, ⟨"§ 1", "A20230039529", "53 a", 2⟩]
def expectedExtFaults_A20230039529_0 : List ParaFault := [⟨"§ 1", "A20230039529 § 53 a", "missing_para"⟩, ⟨"§ 1", "A20230039529 § 53 a", "missing_para"⟩]
theorem ext_verified_A20230039529_0 : checkExtParaRefsTo DkLaw.D.A20230039529.law extRefs_A20230039529_0 = expectedExtFaults_A20230039529_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240046029", "59", 0⟩, ⟨"§ 2, stk. 2", "A20240046029", "62", 0⟩, ⟨"§ 3", "A20240046029", "59", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

end DkLaw.C.B19960076005
