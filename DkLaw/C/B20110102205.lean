import DkLaw.Basic
import DkLaw.D.A19950044330

namespace DkLaw.C.B20110102205
open DkLaw

def extRefs_A19950044330_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A19950044330", "4", 0⟩, ⟨"Indledning (hjemmel)", "A19950044330", "5", 2⟩, ⟨"Indledning (hjemmel)", "A19950044330", "6", 5⟩, ⟨"Indledning (hjemmel)", "A19950044330", "6 a", 0⟩, ⟨"Indledning (hjemmel)", "A19950044330", "6 b", 2⟩, ⟨"Indledning (hjemmel)", "A19950044330", "8", 2⟩]
def expectedExtFaults_A19950044330_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A19950044330 § 6 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A19950044330 § 6 b", "missing_para"⟩]
theorem ext_verified_A19950044330_0 : checkExtParaRefsTo DkLaw.D.A19950044330.law extRefs_A19950044330_0 = expectedExtFaults_A19950044330_0 := by decide +kernel

end DkLaw.C.B20110102205
