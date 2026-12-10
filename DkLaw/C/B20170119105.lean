import DkLaw.Basic
import DkLaw.D.A20230033929

namespace DkLaw.C.B20170119105
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230033929", "7", 0⟩, ⟨"§ 1, stk. 2", "A20230033929", "88", 1⟩, ⟨"§ 6, stk. 6", "A20230033929", "25", 1⟩, ⟨"§ 8, stk. 5", "A20230033929", "26", 0⟩, ⟨"§ 8, stk. 8", "A20230033929", "26", 0⟩, ⟨"§ 13, stk. 2", "A20230033929", "17 a", 0⟩, ⟨"§ 13, stk. 2", "A20230033929", "17 b", 0⟩, ⟨"Indledning (hjemmel)", "A20230033929", "53", 4⟩, ⟨"Indledning (hjemmel)", "A20230033929", "56", 1⟩, ⟨"Indledning (hjemmel)", "A20230033929", "56", 2⟩, ⟨"Indledning (hjemmel)", "A20230033929", "56 a", 0⟩, ⟨"Indledning (hjemmel)", "A20230033929", "104", 3⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := [⟨"§ 13, stk. 2", "A20230033929 § 17 b", "repealed_para"⟩]
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

end DkLaw.C.B20170119105
