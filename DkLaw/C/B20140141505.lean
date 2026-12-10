import DkLaw.Basic
import DkLaw.D.A20260080829

namespace DkLaw.C.B20140141505
open DkLaw

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260080829", "52 p", 7⟩, ⟨"Indledning (hjemmel)", "A20260080829", "85 c", 16⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260080829 § 52 p", "missing_para"⟩]
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.B20140141505
