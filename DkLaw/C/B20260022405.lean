import DkLaw.Basic
import DkLaw.D.A20050074029

namespace DkLaw.C.B20260022405
open DkLaw

def extRefs_A20050074029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20050074029", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20050074029", "12 b", 0⟩]
def expectedExtFaults_A20050074029_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20050074029 § 12 b", "missing_para"⟩]
theorem ext_verified_A20050074029_0 : checkExtParaRefsTo DkLaw.D.A20050074029.law extRefs_A20050074029_0 = expectedExtFaults_A20050074029_0 := by decide +kernel

end DkLaw.C.B20260022405
