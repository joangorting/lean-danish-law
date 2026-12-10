import DkLaw.Basic
import DkLaw.D.A20060066729

namespace DkLaw.C.B20250105205
open DkLaw

def extRefs_A20060066729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20060066729", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20060066729", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20060066729", "8", 0⟩]
def expectedExtFaults_A20060066729_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20060066729 § 8", "repealed_para"⟩]
theorem ext_verified_A20060066729_0 : checkExtParaRefsTo DkLaw.D.A20060066729.law extRefs_A20060066729_0 = expectedExtFaults_A20060066729_0 := by decide +kernel

end DkLaw.C.B20250105205
