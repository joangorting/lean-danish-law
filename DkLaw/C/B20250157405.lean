import DkLaw.Basic
import DkLaw.D.A20090099529

namespace DkLaw.C.B20250157405
open DkLaw

def extRefs_A20090099529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20090099529", "13", 6⟩, ⟨"Indledning (hjemmel)", "A20090099529", "14", 0⟩, ⟨"Indledning (hjemmel)", "A20090099529", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20090099529", "16", 4⟩, ⟨"Indledning (hjemmel)", "A20090099529", "19", 0⟩, ⟨"Indledning (hjemmel)", "A20090099529", "21", 0⟩, ⟨"Indledning (hjemmel)", "A20090099529", "56", 2⟩]
def expectedExtFaults_A20090099529_0 : List ParaFault := []
theorem ext_verified_A20090099529_0 : checkExtParaRefsTo DkLaw.D.A20090099529.law extRefs_A20090099529_0 = expectedExtFaults_A20090099529_0 := by decide +kernel

end DkLaw.C.B20250157405
