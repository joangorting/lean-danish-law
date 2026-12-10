import DkLaw.Basic
import DkLaw.D.A20190127029

namespace DkLaw.C.B20250045505
open DkLaw

def extRefs_A20190127029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190127029", "23", 1⟩, ⟨"Indledning (hjemmel)", "A20190127029", "23", 3⟩]
def expectedExtFaults_A20190127029_0 : List ParaFault := []
theorem ext_verified_A20190127029_0 : checkExtParaRefsTo DkLaw.D.A20190127029.law extRefs_A20190127029_0 = expectedExtFaults_A20190127029_0 := by decide +kernel

end DkLaw.C.B20250045505
