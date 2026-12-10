import DkLaw.Basic
import DkLaw.D.A20240116129

namespace DkLaw.C.B20260108905
open DkLaw

def extRefs_A20240116129_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240116129", "4", 0⟩, ⟨"§ 3, stk. 1", "A20240116129", "5", 0⟩, ⟨"§ 3, stk. 2", "A20240116129", "5", 1⟩, ⟨"§ 3, stk. 2", "A20240116129", "5", 2⟩, ⟨"§ 3, stk. 2", "A20240116129", "5", 3⟩, ⟨"§ 4, stk. 1", "A20240116129", "4", 0⟩, ⟨"§ 4, stk. 1", "A20240116129", "5", 0⟩, ⟨"§ 5", "A20240116129", "5", 0⟩, ⟨"§ 5", "A20240116129", "5", 2⟩, ⟨"§ 24, stk. 2", "A20240116129", "15 b", 1⟩, ⟨"Indledning (hjemmel)", "A20240116129", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20240116129", "5", 4⟩, ⟨"Indledning (hjemmel)", "A20240116129", "20", 3⟩, ⟨"Indledning (hjemmel)", "A20240116129", "21", 0⟩, ⟨"Indledning (hjemmel)", "A20240116129", "45", 2⟩]
def expectedExtFaults_A20240116129_0 : List ParaFault := [⟨"§ 24, stk. 2", "A20240116129 § 15 b", "missing_para"⟩]
theorem ext_verified_A20240116129_0 : checkExtParaRefsTo DkLaw.D.A20240116129.law extRefs_A20240116129_0 = expectedExtFaults_A20240116129_0 := by decide +kernel

end DkLaw.C.B20260108905
