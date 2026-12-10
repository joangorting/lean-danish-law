import DkLaw.Basic
import DkLaw.D.A20260042829
import DkLaw.D.A20260046529

namespace DkLaw.C.B20250116705
open DkLaw

def extRefs_A20260042829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260042829", "1 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260042829", "4 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260042829", "9", 2⟩]
def expectedExtFaults_A20260042829_0 : List ParaFault := []
theorem ext_verified_A20260042829_0 : checkExtParaRefsTo DkLaw.D.A20260042829.law extRefs_A20260042829_0 = expectedExtFaults_A20260042829_0 := by decide +kernel

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260046529", "2 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260046529", "23 q", 0⟩, ⟨"Indledning (hjemmel)", "A20260046529", "23 r", 0⟩, ⟨"Indledning (hjemmel)", "A20260046529", "34", 2⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

end DkLaw.C.B20250116705
