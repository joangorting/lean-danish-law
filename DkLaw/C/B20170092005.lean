import DkLaw.Basic
import DkLaw.D.A20260043229

namespace DkLaw.C.B20170092005
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1", "A20260043229", "7", 1⟩, ⟨"§ 1", "A20260043229", "9", 1⟩, ⟨"§ 1", "A20260043229", "9", 2⟩, ⟨"§ 1", "A20260043229", "33 a", 1⟩, ⟨"§ 3, stk. 2", "A20260043229", "9", 1⟩, ⟨"§ 3, stk. 2", "A20260043229", "9", 2⟩, ⟨"§ 4, stk. 1", "A20260043229", "33 a", 1⟩, ⟨"§ 4, stk. 2", "A20260043229", "33 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260043229", "17", 0⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"§ 1", "A20260043229 § 9", "repealed_para"⟩, ⟨"§ 1", "A20260043229 § 9", "repealed_para"⟩, ⟨"§ 3, stk. 2", "A20260043229 § 9", "repealed_para"⟩, ⟨"§ 3, stk. 2", "A20260043229 § 9", "repealed_para"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20170092005
