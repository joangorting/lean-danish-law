import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20180087805
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 5", "A20260011829", "51", 8⟩, ⟨"§ 9", "A20260011829", "53", 0⟩, ⟨"§ 9", "A20260011829", "54", 1⟩, ⟨"§ 9", "A20260011829", "54", 2⟩, ⟨"§ 10, stk. 1", "A20260011829", "68 a", 0⟩, ⟨"§ 13", "A20260011829", "105", 0⟩, ⟨"§ 14, stk. 2", "A20260011829", "53", 0⟩, ⟨"§ 14, stk. 2", "A20260011829", "54", 1⟩, ⟨"§ 14, stk. 2", "A20260011829", "54", 2⟩, ⟨"§ 14, stk. 2", "A20260011829", "117 c", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "68", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "68", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "68 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260011829", "68 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 9⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := [⟨"§ 10, stk. 1", "A20260011829 § 68 a", "repealed_para"⟩, ⟨"Indledning (hjemmel)", "A20260011829 § 68 a", "repealed_para"⟩, ⟨"Indledning (hjemmel)", "A20260011829 § 68 a", "repealed_para"⟩]
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20180087805
