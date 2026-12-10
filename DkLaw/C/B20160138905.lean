import DkLaw.Basic
import DkLaw.D.A20250001729
import DkLaw.D.A20250033129

namespace DkLaw.C.B20160138905
open DkLaw

def extRefs_A20250001729_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20250001729", "5 b", 0⟩, ⟨"Indledning (hjemmel)", "A20250001729", "4 b", 5⟩, ⟨"Indledning (hjemmel)", "A20250001729", "4 c", 2⟩, ⟨"Indledning (hjemmel)", "A20250001729", "14 a", 2⟩]
def expectedExtFaults_A20250001729_0 : List ParaFault := []
theorem ext_verified_A20250001729_0 : checkExtParaRefsTo DkLaw.D.A20250001729.law extRefs_A20250001729_0 = expectedExtFaults_A20250001729_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20250033129", "117", 1⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

end DkLaw.C.B20160138905
