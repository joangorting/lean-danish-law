import DkLaw.Basic
import DkLaw.D.A20260084229

namespace DkLaw.C.B20260085405
open DkLaw

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260084229", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 5⟩, ⟨"Indledning (hjemmel)", "A20260084229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 e", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20260085405
