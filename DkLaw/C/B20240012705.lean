import DkLaw.Basic
import DkLaw.D.A20130160430

namespace DkLaw.C.B20240012705
open DkLaw

def extRefs_A20130160430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20130160430", "3", 6⟩, ⟨"Indledning (hjemmel)", "A20130160430", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20130160430", "7", 5⟩, ⟨"Indledning (hjemmel)", "A20130160430", "8", 3⟩, ⟨"Indledning (hjemmel)", "A20130160430", "9", 2⟩, ⟨"Indledning (hjemmel)", "A20130160430", "10", 3⟩, ⟨"Indledning (hjemmel)", "A20130160430", "16 a", 1⟩, ⟨"Indledning (hjemmel)", "A20130160430", "16 a", 2⟩]
def expectedExtFaults_A20130160430_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20130160430 § 3, stk. 6", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20130160430 § 8, stk. 3", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20130160430 § 16 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20130160430 § 16 a", "missing_para"⟩]
theorem ext_verified_A20130160430_0 : checkExtParaRefsTo DkLaw.D.A20130160430.law extRefs_A20130160430_0 = expectedExtFaults_A20130160430_0 := by decide +kernel

end DkLaw.C.B20240012705
