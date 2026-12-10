import DkLaw.Basic
import DkLaw.D.A20220140030

namespace DkLaw.C.B20220143205
open DkLaw

def extRefs_A20220140030_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220140030", "4", 3⟩, ⟨"Indledning (hjemmel)", "A20220140030", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20220140030", "5", 3⟩, ⟨"Indledning (hjemmel)", "A20220140030", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20220140030", "16", 5⟩]
def expectedExtFaults_A20220140030_0 : List ParaFault := []
theorem ext_verified_A20220140030_0 : checkExtParaRefsTo DkLaw.D.A20220140030.law extRefs_A20220140030_0 = expectedExtFaults_A20220140030_0 := by decide +kernel

end DkLaw.C.B20220143205
