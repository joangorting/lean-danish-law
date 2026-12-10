import DkLaw.Basic
import DkLaw.D.A20230032130

namespace DkLaw.C.B20230035205
open DkLaw

def extRefs_A20230032130_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230032130", "2", 3⟩, ⟨"Indledning (hjemmel)", "A20230032130", "3", 3⟩, ⟨"Indledning (hjemmel)", "A20230032130", "7", 5⟩, ⟨"Indledning (hjemmel)", "A20230032130", "9", 2⟩, ⟨"Indledning (hjemmel)", "A20230032130", "11", 2⟩, ⟨"Indledning (hjemmel)", "A20230032130", "12", 5⟩, ⟨"Indledning (hjemmel)", "A20230032130", "13", 5⟩, ⟨"Indledning (hjemmel)", "A20230032130", "14", 7⟩, ⟨"Indledning (hjemmel)", "A20230032130", "16", 2⟩, ⟨"Indledning (hjemmel)", "A20230032130", "22", 3⟩]
def expectedExtFaults_A20230032130_0 : List ParaFault := []
theorem ext_verified_A20230032130_0 : checkExtParaRefsTo DkLaw.D.A20230032130.law extRefs_A20230032130_0 = expectedExtFaults_A20230032130_0 := by decide +kernel

end DkLaw.C.B20230035205
