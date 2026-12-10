import DkLaw.Basic
import DkLaw.D.A20240116129

namespace DkLaw.C.B20260117305
open DkLaw

def extRefs_A20240116129_0 : List ExtParaRef := [⟨"§ 21", "A20240116129", "24", 0⟩, ⟨"Indledning (hjemmel)", "A20240116129", "8", 1⟩, ⟨"Indledning (hjemmel)", "A20240116129", "9", 1⟩, ⟨"Indledning (hjemmel)", "A20240116129", "19", 2⟩, ⟨"Indledning (hjemmel)", "A20240116129", "24", 2⟩, ⟨"Indledning (hjemmel)", "A20240116129", "30", 2⟩, ⟨"Indledning (hjemmel)", "A20240116129", "45", 2⟩]
def expectedExtFaults_A20240116129_0 : List ParaFault := []
theorem ext_verified_A20240116129_0 : checkExtParaRefsTo DkLaw.D.A20240116129.law extRefs_A20240116129_0 = expectedExtFaults_A20240116129_0 := by decide +kernel

end DkLaw.C.B20260117305
