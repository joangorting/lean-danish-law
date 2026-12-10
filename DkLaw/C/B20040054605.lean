import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20040054605
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20250129829", "339 a", 0⟩, ⟨"§ 1, stk. 3", "A20250129829", "453", 0⟩, ⟨"§ 1, stk. 3", "A20250129829", "456 m", 1⟩, ⟨"§ 1, stk. 3", "A20250129829", "475 g", 1⟩, ⟨"§ 1, stk. 4", "A20250129829", "748", 1⟩, ⟨"§ 2, stk. 2", "A20250129829", "356 a", 1⟩, ⟨"§ 2, stk. 3", "A20250129829", "747", 0⟩, ⟨"§ 2, stk. 5", "A20250129829", "31", 0⟩, ⟨"§ 2, stk. 6", "A20250129829", "31", 0⟩, ⟨"§ 4, stk. 3", "A20250129829", "31", 0⟩, ⟨"§ 6, stk. 1", "A20250129829", "41 f", 2⟩, ⟨"§ 7, stk. 1", "A20250129829", "41 f", 2⟩, ⟨"§ 7, stk. 1", "A20250129829", "41 f", 5⟩, ⟨"§ 7, stk. 2", "A20250129829", "41 b", 0⟩, ⟨"§ 7, stk. 2", "A20250129829", "41 f", 1⟩, ⟨"§ 9, stk. 3", "A20250129829", "41 a", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := [⟨"§ 2, stk. 2", "A20250129829 § 356 a", "missing_para"⟩]
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20040054605
