import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20240159605
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1", "A20250129829", "101 e", 2⟩, ⟨"§ 2, stk. 1", "A20250129829", "310 c", 3⟩, ⟨"§ 2, stk. 1", "A20250129829", "101 e", 2⟩, ⟨"§ 2, stk. 1", "A20250129829", "101 e", 5⟩, ⟨"§ 2, stk. 2", "A20250129829", "101 b", 0⟩, ⟨"§ 2, stk. 2", "A20250129829", "101 e", 1⟩, ⟨"§ 4, stk. 3", "A20250129829", "102", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := [⟨"§ 1", "A20250129829 § 101 e", "missing_para"⟩, ⟨"§ 2, stk. 1", "A20250129829 § 310 c", "missing_para"⟩, ⟨"§ 2, stk. 1", "A20250129829 § 101 e", "missing_para"⟩, ⟨"§ 2, stk. 1", "A20250129829 § 101 e", "missing_para"⟩, ⟨"§ 2, stk. 2", "A20250129829 § 101 b", "missing_para"⟩, ⟨"§ 2, stk. 2", "A20250129829 § 101 e", "missing_para"⟩]
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20240159605
