import DkLaw.Basic
import DkLaw.D.A20260064129

namespace DkLaw.C.B20090100405
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064129", "188", 3⟩, ⟨"§ 1, stk. 1", "A20260064129", "188", 4⟩, ⟨"§ 1, stk. 1", "A20260064129", "188", 5⟩, ⟨"§ 2, stk. 1", "A20260064129", "188", 3⟩, ⟨"§ 6, stk. 1", "A20260064129", "188", 5⟩, ⟨"Indledning (hjemmel)", "A20260064129", "188", 5⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20260064129 § 188", "repealed_para"⟩, ⟨"§ 1, stk. 1", "A20260064129 § 188", "repealed_para"⟩, ⟨"§ 1, stk. 1", "A20260064129 § 188", "repealed_para"⟩, ⟨"§ 2, stk. 1", "A20260064129 § 188", "repealed_para"⟩, ⟨"§ 6, stk. 1", "A20260064129 § 188", "repealed_para"⟩, ⟨"Indledning (hjemmel)", "A20260064129 § 188", "repealed_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20090100405
