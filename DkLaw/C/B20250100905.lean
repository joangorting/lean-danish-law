import DkLaw.Basic
import DkLaw.D.A20260043229

namespace DkLaw.C.B20250100905
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1", "A20260043229", "2", 1⟩, ⟨"§ 4, stk. 1", "A20260043229", "2", 1⟩, ⟨"§ 5, stk. 1", "A20260043229", "14", 0⟩, ⟨"§ 6, stk. 1", "A20260043229", "7", 0⟩, ⟨"§ 7", "A20260043229", "2", 1⟩, ⟨"§ 9", "A20260043229", "71 a", 0⟩, ⟨"§ 10", "A20260043229", "64", 0⟩, ⟨"§ 10", "A20260043229", "64 c", 1⟩, ⟨"§ 10", "A20260043229", "64 c", 2⟩, ⟨"§ 10", "A20260043229", "64 c", 3⟩, ⟨"§ 10", "A20260043229", "64 c", 4⟩, ⟨"§ 15, stk. 4", "A20260043229", "198", 0⟩, ⟨"§ 15, stk. 5", "A20260043229", "198", 0⟩, ⟨"§ 15, stk. 6", "A20260043229", "64 c", 3⟩, ⟨"§ 18, stk. 1", "A20260043229", "223", 0⟩, ⟨"§ 18, stk. 1", "A20260043229", "224", 0⟩, ⟨"§ 20", "A20260043229", "374", 0⟩, ⟨"§ 20", "A20260043229", "374", 2⟩, ⟨"Indledning (hjemmel)", "A20260043229", "2", 6⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"§ 1", "A20260043229 § 2", "repealed_para"⟩, ⟨"§ 4, stk. 1", "A20260043229 § 2", "repealed_para"⟩, ⟨"§ 7", "A20260043229 § 2", "repealed_para"⟩, ⟨"Indledning (hjemmel)", "A20260043229 § 2", "repealed_para"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20250100905
