import DkLaw.Basic
import DkLaw.D.A20260038329
import DkLaw.D.A20260087029

namespace DkLaw.C.B20250000605
open DkLaw

def extRefs_A20260038329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260038329", "2", 12⟩, ⟨"Indledning (hjemmel)", "A20260038329", "18", 2⟩]
def expectedExtFaults_A20260038329_0 : List ParaFault := []
theorem ext_verified_A20260038329_0 : checkExtParaRefsTo DkLaw.D.A20260038329.law extRefs_A20260038329_0 = expectedExtFaults_A20260038329_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260087029", "28", 1⟩, ⟨"Indledning (hjemmel)", "A20260087029", "28", 1⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20250000605
