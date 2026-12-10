import DkLaw.Basic
import DkLaw.D.A20260066929
import DkLaw.D.B20240175505

namespace DkLaw.C.B20190029605
open DkLaw

def extRefs_A20260066929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260066929", "25 a", 3⟩, ⟨"§ 2, stk. 1", "A20260066929", "25 a", 1⟩, ⟨"§ 2, stk. 1", "A20260066929", "4 a", 0⟩, ⟨"§ 2, stk. 1", "A20260066929", "25 a", 2⟩, ⟨"§ 2, stk. 1", "A20260066929", "25 c", 2⟩, ⟨"§ 2, stk. 2", "A20260066929", "25 b", 3⟩, ⟨"Indledning (hjemmel)", "A20260066929", "25", 0⟩, ⟨"Indledning (hjemmel)", "A20260066929", "25 a", 5⟩]
def expectedExtFaults_A20260066929_0 : List ParaFault := []
theorem ext_verified_A20260066929_0 : checkExtParaRefsTo DkLaw.D.A20260066929.law extRefs_A20260066929_0 = expectedExtFaults_A20260066929_0 := by decide +kernel

def extRefs_B20240175505_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "B20240175505", "28", 1⟩, ⟨"§ 2, stk. 1", "B20240175505", "26", 3⟩, ⟨"§ 2, stk. 1", "B20240175505", "27", 3⟩, ⟨"§ 2, stk. 1", "B20240175505", "27", 4⟩, ⟨"§ 2, stk. 1", "B20240175505", "48", 5⟩, ⟨"§ 2, stk. 1", "B20240175505", "55", 2⟩, ⟨"§ 2, stk. 1", "B20240175505", "45", 0⟩, ⟨"§ 2, stk. 1", "B20240175505", "52", 0⟩, ⟨"§ 2, stk. 1", "B20240175505", "24", 0⟩, ⟨"§ 6, stk. 2", "B20240175505", "25", 0⟩, ⟨"§ 6, stk. 2", "B20240175505", "27", 0⟩]
def expectedExtFaults_B20240175505_0 : List ParaFault := [⟨"§ 2, stk. 1", "B20240175505 § 26, stk. 3", "stk_out_of_range"⟩, ⟨"§ 2, stk. 1", "B20240175505 § 27, stk. 3", "stk_out_of_range"⟩, ⟨"§ 2, stk. 1", "B20240175505 § 27, stk. 4", "stk_out_of_range"⟩, ⟨"§ 2, stk. 1", "B20240175505 § 48, stk. 5", "stk_out_of_range"⟩, ⟨"§ 2, stk. 1", "B20240175505 § 55, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_B20240175505_0 : checkExtParaRefsTo DkLaw.D.B20240175505.law extRefs_B20240175505_0 = expectedExtFaults_B20240175505_0 := by decide +kernel

end DkLaw.C.B20190029605
