import DkLaw.Basic
import DkLaw.D.A20260011929

namespace DkLaw.C.B20250051605
open DkLaw

def extRefs_A20260011929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260011929", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20260011929", "45", 2⟩, ⟨"Indledning (hjemmel)", "A20260011929", "24 a", 0⟩]
def expectedExtFaults_A20260011929_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260011929 § 24 a", "missing_para"⟩]
theorem ext_verified_A20260011929_0 : checkExtParaRefsTo DkLaw.D.A20260011929.law extRefs_A20260011929_0 = expectedExtFaults_A20260011929_0 := by decide +kernel

end DkLaw.C.B20250051605
