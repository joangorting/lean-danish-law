import DkLaw.Basic
import DkLaw.D.A20260068129

namespace DkLaw.C.A20210209830
open DkLaw

def extRefs_A20260068129_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "A20260068129", "5", 1⟩, ⟨"§ 10, stk. 2", "A20260068129", "7 e", 4⟩, ⟨"§ 10, stk. 2", "A20260068129", "7 e", 5⟩, ⟨"§ 10, stk. 2", "A20260068129", "7 g", 0⟩, ⟨"§ 10, stk. 2", "A20260068129", "10 a", 1⟩, ⟨"§ 10, stk. 3", "A20260068129", "5", 1⟩, ⟨"§ 10, stk. 3", "A20260068129", "7 e", 4⟩, ⟨"§ 10, stk. 3", "A20260068129", "7 e", 5⟩, ⟨"§ 10, stk. 3", "A20260068129", "7 g", 0⟩, ⟨"§ 10, stk. 3", "A20260068129", "10 a", 1⟩]
def expectedExtFaults_A20260068129_0 : List ParaFault := [⟨"§ 10, stk. 2", "A20260068129 § 7 e, stk. 5", "stk_out_of_range"⟩, ⟨"§ 10, stk. 2", "A20260068129 § 7 g", "repealed_para"⟩, ⟨"§ 10, stk. 3", "A20260068129 § 7 e, stk. 5", "stk_out_of_range"⟩, ⟨"§ 10, stk. 3", "A20260068129 § 7 g", "repealed_para"⟩]
theorem ext_verified_A20260068129_0 : checkExtParaRefsTo DkLaw.D.A20260068129.law extRefs_A20260068129_0 = expectedExtFaults_A20260068129_0 := by decide +kernel

end DkLaw.C.A20210209830
