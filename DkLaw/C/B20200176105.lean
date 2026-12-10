import DkLaw.Basic
import DkLaw.D.A20200040029

namespace DkLaw.C.B20200176105
open DkLaw

def extRefs_A20200040029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200040029", "13", 0⟩]
def expectedExtFaults_A20200040029_0 : List ParaFault := []
theorem ext_verified_A20200040029_0 : checkExtParaRefsTo DkLaw.D.A20200040029.law extRefs_A20200040029_0 = expectedExtFaults_A20200040029_0 := by decide +kernel

end DkLaw.C.B20200176105
