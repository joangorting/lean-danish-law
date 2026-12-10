import DkLaw.Basic
import DkLaw.D.A20250108029
import DkLaw.D.A20260066729

namespace DkLaw.C.B20090036705
open DkLaw

def extRefs_A20250108029_0 : List ExtParaRef := [⟨"§ 4", "A20250108029", "10", 0⟩]
def expectedExtFaults_A20250108029_0 : List ParaFault := []
theorem ext_verified_A20250108029_0 : checkExtParaRefsTo DkLaw.D.A20250108029.law extRefs_A20250108029_0 = expectedExtFaults_A20250108029_0 := by decide +kernel

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 4", "A20260066729", "81", 0⟩, ⟨"Indledning (hjemmel)", "A20260066729", "39 a", 0⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260066729 § 39 a", "repealed_para"⟩]
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

end DkLaw.C.B20090036705
