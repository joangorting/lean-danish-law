import DkLaw.Basic
import DkLaw.D.A20120011230

namespace DkLaw.C.B20250091405
open DkLaw

def extRefs_A20120011230_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20120011230", "4 a", 3⟩, ⟨"Indledning (hjemmel)", "A20120011230", "21 a", 2⟩]
def expectedExtFaults_A20120011230_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20120011230 § 4 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20120011230 § 21 a", "missing_para"⟩]
theorem ext_verified_A20120011230_0 : checkExtParaRefsTo DkLaw.D.A20120011230.law extRefs_A20120011230_0 = expectedExtFaults_A20120011230_0 := by decide +kernel

end DkLaw.C.B20250091405
