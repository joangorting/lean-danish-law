import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20260118405
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250129829", "334", 7⟩, ⟨"Indledning (hjemmel)", "A20250129829", "741", 4⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20260118405
