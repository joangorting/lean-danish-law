import DkLaw.Basic
import DkLaw.D.A20170153230
import DkLaw.D.A20250150029

namespace DkLaw.C.B20240116805
open DkLaw

def extRefs_A20170153230_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170153230", "4", 2⟩]
def expectedExtFaults_A20170153230_0 : List ParaFault := []
theorem ext_verified_A20170153230_0 : checkExtParaRefsTo DkLaw.D.A20170153230.law extRefs_A20170153230_0 = expectedExtFaults_A20170153230_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20250150029", "8 a", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.B20240116805
