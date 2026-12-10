import DkLaw.Basic
import DkLaw.D.A20130160430

namespace DkLaw.C.B20240094605
open DkLaw

def extRefs_A20130160430_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20130160430", "3", 0⟩, ⟨"§ 3, stk. 1", "A20130160430", "4", 0⟩, ⟨"§ 3, stk. 1", "A20130160430", "5 b", 0⟩, ⟨"§ 3, stk. 1", "A20130160430", "7", 0⟩, ⟨"§ 18", "A20130160430", "14", 0⟩, ⟨"Indledning (hjemmel)", "A20130160430", "5 a", 5⟩, ⟨"Indledning (hjemmel)", "A20130160430", "16 a", 1⟩, ⟨"Indledning (hjemmel)", "A20130160430", "16 a", 2⟩]
def expectedExtFaults_A20130160430_0 : List ParaFault := [⟨"§ 3, stk. 1", "A20130160430 § 5 b", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20130160430 § 5 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20130160430 § 16 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20130160430 § 16 a", "missing_para"⟩]
theorem ext_verified_A20130160430_0 : checkExtParaRefsTo DkLaw.D.A20130160430.law extRefs_A20130160430_0 = expectedExtFaults_A20130160430_0 := by decide +kernel

end DkLaw.C.B20240094605
