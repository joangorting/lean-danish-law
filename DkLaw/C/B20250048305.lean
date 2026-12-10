import DkLaw.Basic
import DkLaw.D.A20260043829

namespace DkLaw.C.B20250048305
open DkLaw

def extRefs_A20260043829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260043829", "3", 2⟩, ⟨"Indledning (hjemmel)", "A20260043829", "3", 4⟩, ⟨"Indledning (hjemmel)", "A20260043829", "3", 5⟩, ⟨"Indledning (hjemmel)", "A20260043829", "3 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260043829", "3 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260043829", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20260043829", "4 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260043829", "4 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260043829", "4 a", 5⟩, ⟨"Indledning (hjemmel)", "A20260043829", "4 a", 7⟩, ⟨"Indledning (hjemmel)", "A20260043829", "4 a", 8⟩, ⟨"Indledning (hjemmel)", "A20260043829", "5", 3⟩, ⟨"Indledning (hjemmel)", "A20260043829", "6", 3⟩, ⟨"Indledning (hjemmel)", "A20260043829", "7 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260043829", "9", 2⟩]
def expectedExtFaults_A20260043829_0 : List ParaFault := []
theorem ext_verified_A20260043829_0 : checkExtParaRefsTo DkLaw.D.A20260043829.law extRefs_A20260043829_0 = expectedExtFaults_A20260043829_0 := by decide +kernel

end DkLaw.C.B20250048305
