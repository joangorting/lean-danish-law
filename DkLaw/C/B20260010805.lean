import DkLaw.Basic
import DkLaw.D.A20240023029

namespace DkLaw.C.B20260010805
open DkLaw

def extRefs_A20240023029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240023029", "3", 1⟩]
def expectedExtFaults_A20240023029_0 : List ParaFault := []
theorem ext_verified_A20240023029_0 : checkExtParaRefsTo DkLaw.D.A20240023029.law extRefs_A20240023029_0 = expectedExtFaults_A20240023029_0 := by decide +kernel

end DkLaw.C.B20260010805
