import DkLaw.Basic
import DkLaw.D.A20030121430

namespace DkLaw.C.B20130113305
open DkLaw

def extRefs_A20030121430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20030121430", "1 a", 2⟩]
def expectedExtFaults_A20030121430_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20030121430 § 1 a", "missing_para"⟩]
theorem ext_verified_A20030121430_0 : checkExtParaRefsTo DkLaw.D.A20030121430.law extRefs_A20030121430_0 = expectedExtFaults_A20030121430_0 := by decide +kernel

end DkLaw.C.B20130113305
