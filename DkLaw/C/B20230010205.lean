import DkLaw.Basic
import DkLaw.D.A20220044530

namespace DkLaw.C.B20230010205
open DkLaw

def extRefs_A20220044530_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220044530", "11", 2⟩, ⟨"Indledning (hjemmel)", "A20220044530", "11", 3⟩, ⟨"Indledning (hjemmel)", "A20220044530", "12", 1⟩, ⟨"Indledning (hjemmel)", "A20220044530", "13", 6⟩, ⟨"Indledning (hjemmel)", "A20220044530", "16", 0⟩]
def expectedExtFaults_A20220044530_0 : List ParaFault := []
theorem ext_verified_A20220044530_0 : checkExtParaRefsTo DkLaw.D.A20220044530.law extRefs_A20220044530_0 = expectedExtFaults_A20220044530_0 := by decide +kernel

end DkLaw.C.B20230010205
