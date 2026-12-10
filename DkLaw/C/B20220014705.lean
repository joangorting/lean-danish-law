import DkLaw.Basic
import DkLaw.D.A20260068129

namespace DkLaw.C.B20220014705
open DkLaw

def extRefs_A20260068129_0 : List ExtParaRef := [⟨"§ 1", "A20260068129", "5", 1⟩, ⟨"§ 1", "A20260068129", "7 e", 4⟩, ⟨"§ 1", "A20260068129", "7 e", 5⟩, ⟨"§ 1", "A20260068129", "7 g", 0⟩, ⟨"§ 1", "A20260068129", "10 a", 1⟩]
def expectedExtFaults_A20260068129_0 : List ParaFault := [⟨"§ 1", "A20260068129 § 7 e, stk. 5", "stk_out_of_range"⟩, ⟨"§ 1", "A20260068129 § 7 g", "repealed_para"⟩]
theorem ext_verified_A20260068129_0 : checkExtParaRefsTo DkLaw.D.A20260068129.law extRefs_A20260068129_0 = expectedExtFaults_A20260068129_0 := by decide +kernel

end DkLaw.C.B20220014705
