import DkLaw.Basic
import DkLaw.D.A20230033929

namespace DkLaw.C.B20260115305
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230033929", "75", 4⟩, ⟨"Indledning (hjemmel)", "A20230033929", "75 b", 2⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20230033929 § 75, stk. 4", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20230033929 § 75 b", "missing_para"⟩]
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

end DkLaw.C.B20260115305
