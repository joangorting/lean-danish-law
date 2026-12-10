import DkLaw.Basic
import DkLaw.D.A20250033129

namespace DkLaw.C.B20180062305
open DkLaw

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250033129", "8 a", 1⟩, ⟨"Indledning (hjemmel)", "A20250033129", "8 a", 2⟩, ⟨"Indledning (hjemmel)", "A20250033129", "8 b", 0⟩, ⟨"Indledning (hjemmel)", "A20250033129", "12", 1⟩, ⟨"Indledning (hjemmel)", "A20250033129", "12", 2⟩, ⟨"Indledning (hjemmel)", "A20250033129", "12", 3⟩, ⟨"Indledning (hjemmel)", "A20250033129", "13", 1⟩, ⟨"Indledning (hjemmel)", "A20250033129", "13", 2⟩, ⟨"Indledning (hjemmel)", "A20250033129", "350", 2⟩, ⟨"Indledning (hjemmel)", "A20250033129", "367", 4⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

end DkLaw.C.B20180062305
