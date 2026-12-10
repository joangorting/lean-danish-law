import DkLaw.Basic
import DkLaw.D.A20240104329

namespace DkLaw.C.B20260113605
open DkLaw

def extRefs_A20240104329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240104329", "11", 0⟩, ⟨"Indledning (hjemmel)", "A20240104329", "12", 1⟩, ⟨"Indledning (hjemmel)", "A20240104329", "12 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240104329", "15", 2⟩, ⟨"Indledning (hjemmel)", "A20240104329", "16", 0⟩, ⟨"Indledning (hjemmel)", "A20240104329", "17", 0⟩, ⟨"Indledning (hjemmel)", "A20240104329", "18", 3⟩, ⟨"Indledning (hjemmel)", "A20240104329", "18", 4⟩]
def expectedExtFaults_A20240104329_0 : List ParaFault := []
theorem ext_verified_A20240104329_0 : checkExtParaRefsTo DkLaw.D.A20240104329.law extRefs_A20240104329_0 = expectedExtFaults_A20240104329_0 := by decide +kernel

end DkLaw.C.B20260113605
