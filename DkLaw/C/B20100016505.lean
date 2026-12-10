import DkLaw.Basic
import DkLaw.D.A20060066729

namespace DkLaw.C.B20100016505
open DkLaw

def extRefs_A20060066729_0 : List ExtParaRef := [⟨"§ 1", "A20060066729", "13 b", 0⟩, ⟨"Indledning (hjemmel)", "A20060066729", "13 b", 6⟩]
def expectedExtFaults_A20060066729_0 : List ParaFault := [⟨"§ 1", "A20060066729 § 13 b", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20060066729 § 13 b", "missing_para"⟩]
theorem ext_verified_A20060066729_0 : checkExtParaRefsTo DkLaw.D.A20060066729.law extRefs_A20060066729_0 = expectedExtFaults_A20060066729_0 := by decide +kernel

end DkLaw.C.B20100016505
