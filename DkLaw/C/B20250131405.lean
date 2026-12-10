import DkLaw.Basic
import DkLaw.D.A20230033929

namespace DkLaw.C.B20250131405
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20230033929", "22", 2⟩, ⟨"§ 15, stk. 2", "A20230033929", "44 a", 0⟩, ⟨"§ 15, stk. 2", "A20230033929", "44", 0⟩, ⟨"§ 17", "A20230033929", "75 b", 0⟩, ⟨"§ 17", "A20230033929", "105", 3⟩, ⟨"Indledning (hjemmel)", "A20230033929", "75", 4⟩, ⟨"Indledning (hjemmel)", "A20230033929", "75 b", 2⟩, ⟨"Indledning (hjemmel)", "A20230033929", "104", 3⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := [⟨"§ 17", "A20230033929 § 75 b", "missing_para"⟩, ⟨"§ 17", "A20230033929 § 105, stk. 3", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20230033929 § 75, stk. 4", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20230033929 § 75 b", "missing_para"⟩]
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

end DkLaw.C.B20250131405
