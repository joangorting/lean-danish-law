import DkLaw.Basic
import DkLaw.D.A20250045729
import DkLaw.D.A20250129829

namespace DkLaw.C.B20230152305
open DkLaw

def extRefs_A20250045729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250045729", "353", 2⟩, ⟨"Indledning (hjemmel)", "A20250045729", "354", 0⟩, ⟨"Indledning (hjemmel)", "A20250045729", "358", 0⟩]
def expectedExtFaults_A20250045729_0 : List ParaFault := []
theorem ext_verified_A20250045729_0 : checkExtParaRefsTo DkLaw.D.A20250045729.law extRefs_A20250045729_0 = expectedExtFaults_A20250045729_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20250129829", "355", 0⟩, ⟨"§ 1, stk. 3", "A20250129829", "356", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20230152305
