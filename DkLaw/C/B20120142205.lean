import DkLaw.Basic
import DkLaw.D.A20240028029

namespace DkLaw.C.B20120142205
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240028029", "70 g", 6⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240028029 § 70 g", "missing_para"⟩]
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

end DkLaw.C.B20120142205
