import DkLaw.Basic
import DkLaw.D.A19480013730

namespace DkLaw.C.A20050057830
open DkLaw

def extRefs_A19480013730_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A19480013730", "5", 0⟩, ⟨"§ 5, stk. 1", "A19480013730", "6", 0⟩, ⟨"§ 5, stk. 1", "A19480013730", "10", 2⟩, ⟨"§ 5, stk. 1", "A19480013730", "13", 0⟩, ⟨"§ 5, stk. 2", "A19480013730", "2", 0⟩]
def expectedExtFaults_A19480013730_0 : List ParaFault := [⟨"§ 5, stk. 1", "A19480013730 § 10, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_A19480013730_0 : checkExtParaRefsTo DkLaw.D.A19480013730.law extRefs_A19480013730_0 = expectedExtFaults_A19480013730_0 := by decide +kernel

end DkLaw.C.A20050057830
