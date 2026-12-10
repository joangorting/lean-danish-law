import DkLaw.Basic
import DkLaw.D.A20250033129

namespace DkLaw.C.B20240053405
open DkLaw

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250033129", "211", 2⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20250033129 § 211", "repealed_para"⟩]
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

end DkLaw.C.B20240053405
