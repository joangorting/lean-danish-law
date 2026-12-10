import DkLaw.Basic
import DkLaw.D.A20010028630

namespace DkLaw.C.B20040132305
open DkLaw

def extRefs_A20010028630_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20010028630", "3", 0⟩, ⟨"§ 1, stk. 1", "A20010028630", "4", 0⟩, ⟨"§ 1, stk. 1", "A20010028630", "6", 2⟩, ⟨"§ 1, stk. 1", "A20010028630", "11", 0⟩, ⟨"§ 1, stk. 1", "A20010028630", "23", 0⟩]
def expectedExtFaults_A20010028630_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20010028630 § 6, stk. 2", "stk_out_of_range"⟩, ⟨"§ 1, stk. 1", "A20010028630 § 23", "missing_para"⟩]
theorem ext_verified_A20010028630_0 : checkExtParaRefsTo DkLaw.D.A20010028630.law extRefs_A20010028630_0 = expectedExtFaults_A20010028630_0 := by decide +kernel

end DkLaw.C.B20040132305
