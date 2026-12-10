import DkLaw.Basic
import DkLaw.D.A20190127029

namespace DkLaw.C.B20220100105
open DkLaw

def extRefs_A20190127029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190127029", "22 a", 0⟩, ⟨"Indledning (hjemmel)", "A20190127029", "22 b", 0⟩]
def expectedExtFaults_A20190127029_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20190127029 § 22 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20190127029 § 22 b", "missing_para"⟩]
theorem ext_verified_A20190127029_0 : checkExtParaRefsTo DkLaw.D.A20190127029.law extRefs_A20190127029_0 = expectedExtFaults_A20190127029_0 := by decide +kernel

end DkLaw.C.B20220100105
