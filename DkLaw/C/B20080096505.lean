import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20080096505
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260011829", "39 a", 1⟩, ⟨"§ 1, stk. 2", "A20260011829", "39 a", 1⟩, ⟨"§ 4, stk. 1", "A20260011829", "39 a", 2⟩, ⟨"§ 5, stk. 1", "A20260011829", "39 a", 4⟩, ⟨"§ 5, stk. 1", "A20260011829", "39 a", 1⟩, ⟨"§ 5, stk. 1", "A20260011829", "39 a", 2⟩, ⟨"§ 5, stk. 1", "A20260011829", "39 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260011829", "39 a", 5⟩, ⟨"Indledning (hjemmel)", "A20260011829", "56", 2⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20260011829 § 39 a", "missing_para"⟩, ⟨"§ 1, stk. 2", "A20260011829 § 39 a", "missing_para"⟩, ⟨"§ 4, stk. 1", "A20260011829 § 39 a", "missing_para"⟩, ⟨"§ 5, stk. 1", "A20260011829 § 39 a", "missing_para"⟩, ⟨"§ 5, stk. 1", "A20260011829 § 39 a", "missing_para"⟩, ⟨"§ 5, stk. 1", "A20260011829 § 39 a", "missing_para"⟩, ⟨"§ 5, stk. 1", "A20260011829 § 39 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20260011829 § 39 a", "missing_para"⟩]
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20080096505
