import DkLaw.Basic
import DkLaw.D.A20250108029
import DkLaw.D.A20250140029

namespace DkLaw.C.B20200184305
open DkLaw

def extRefs_A20250108029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250108029", "15", 0⟩, ⟨"§ 3, stk. 1", "A20250108029", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20250108029", "15", 2⟩]
def expectedExtFaults_A20250108029_0 : List ParaFault := []
theorem ext_verified_A20250108029_0 : checkExtParaRefsTo DkLaw.D.A20250108029.law extRefs_A20250108029_0 = expectedExtFaults_A20250108029_0 := by decide +kernel

def extRefs_A20250140029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250140029", "9", 2⟩, ⟨"Indledning (hjemmel)", "A20250140029", "9 a", 0⟩]
def expectedExtFaults_A20250140029_0 : List ParaFault := []
theorem ext_verified_A20250140029_0 : checkExtParaRefsTo DkLaw.D.A20250140029.law extRefs_A20250140029_0 = expectedExtFaults_A20250140029_0 := by decide +kernel

end DkLaw.C.B20200184305
