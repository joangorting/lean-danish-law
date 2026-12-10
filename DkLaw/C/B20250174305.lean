import DkLaw.Basic
import DkLaw.D.A20250162130

namespace DkLaw.C.B20250174305
open DkLaw

def extRefs_A20250162130_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250162130", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20250162130", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20250162130", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20250162130", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20250162130", "5", 1⟩, ⟨"Indledning (hjemmel)", "A20250162130", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20250162130", "8", 0⟩]
def expectedExtFaults_A20250162130_0 : List ParaFault := []
theorem ext_verified_A20250162130_0 : checkExtParaRefsTo DkLaw.D.A20250162130.law extRefs_A20250162130_0 = expectedExtFaults_A20250162130_0 := by decide +kernel

end DkLaw.C.B20250174305
