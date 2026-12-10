import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260044229

namespace DkLaw.C.B20180010305
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 9", "A20250129429", "152", 0⟩, ⟨"§ 9", "A20250129429", "152 c", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 10", "A20260044229", "81", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260044229", "80", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "84", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

end DkLaw.C.B20180010305
