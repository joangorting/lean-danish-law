import DkLaw.Basic
import DkLaw.D.A20250105929

namespace DkLaw.C.B20250115505
open DkLaw

def extRefs_A20250105929_0 : List ExtParaRef := [⟨"§ 80, stk. 1", "A20250105929", "58", 0⟩, ⟨"§ 81", "A20250105929", "60", 0⟩, ⟨"§ 81", "A20250105929", "63", 0⟩, ⟨"Indledning (hjemmel)", "A20250105929", "23 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250105929", "48", 2⟩, ⟨"Indledning (hjemmel)", "A20250105929", "48", 3⟩, ⟨"Indledning (hjemmel)", "A20250105929", "48", 4⟩, ⟨"Indledning (hjemmel)", "A20250105929", "52", 3⟩, ⟨"Indledning (hjemmel)", "A20250105929", "59", 2⟩]
def expectedExtFaults_A20250105929_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20250105929 § 23 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20250105929 § 48, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20250105929_0 : checkExtParaRefsTo DkLaw.D.A20250105929.law extRefs_A20250105929_0 = expectedExtFaults_A20250105929_0 := by decide +kernel

end DkLaw.C.B20250115505
