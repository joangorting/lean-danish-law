import DkLaw.Basic
import DkLaw.D.A20260001329
import DkLaw.D.A20260087029

namespace DkLaw.C.B20170107405
open DkLaw

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 15", "A20260001329", "16 a", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 7", "A20260087029", "24 a", 0⟩, ⟨"§ 7", "A20260087029", "24 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260087029", "43", 3⟩, ⟨"Indledning (hjemmel)", "A20260087029", "43", 4⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20170107405
