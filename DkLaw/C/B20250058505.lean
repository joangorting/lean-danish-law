import DkLaw.Basic
import DkLaw.D.A20260087029

namespace DkLaw.C.B20250058505
open DkLaw

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260087029", "30 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260087029", "52", 0⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20250058505
