import DkLaw.Basic
import DkLaw.D.A20220034130

namespace DkLaw.C.B20220132505
open DkLaw

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 1", "A20220034130", "53 a", 1⟩, ⟨"§ 3", "A20220034130", "53", 3⟩, ⟨"§ 3", "A20220034130", "46", 0⟩, ⟨"§ 3", "A20220034130", "47", 0⟩, ⟨"§ 4, stk. 1", "A20220034130", "53", 3⟩, ⟨"§ 5, stk. 2", "A20220034130", "119", 0⟩, ⟨"§ 5, stk. 2", "A20220034130", "120", 0⟩, ⟨"§ 6", "A20220034130", "53", 2⟩, ⟨"§ 7, stk. 2", "A20220034130", "53", 3⟩, ⟨"§ 8", "A20220034130", "53", 3⟩, ⟨"§ 9, stk. 1", "A20220034130", "53", 3⟩, ⟨"§ 9, stk. 2", "A20220034130", "53", 3⟩, ⟨"§ 10, stk. 1", "A20220034130", "53", 3⟩, ⟨"§ 11, stk. 1", "A20220034130", "53", 3⟩, ⟨"§ 12", "A20220034130", "53 a", 0⟩, ⟨"Indledning (hjemmel)", "A20220034130", "53 a", 6⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := [⟨"§ 1", "A20220034130 § 53 a", "missing_para"⟩, ⟨"§ 12", "A20220034130 § 53 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20220034130 § 53 a", "missing_para"⟩]
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

end DkLaw.C.B20220132505
