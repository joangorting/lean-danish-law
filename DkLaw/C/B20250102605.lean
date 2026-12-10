import DkLaw.Basic
import DkLaw.D.A20130160430
import DkLaw.D.A20200135029

namespace DkLaw.C.B20250102605
open DkLaw

def extRefs_A20130160430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20130160430", "11", 3⟩]
def expectedExtFaults_A20130160430_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20130160430 § 11, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20130160430_0 : checkExtParaRefsTo DkLaw.D.A20130160430.law extRefs_A20130160430_0 = expectedExtFaults_A20130160430_0 := by decide +kernel

def extRefs_A20200135029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200135029", "44 c", 2⟩, ⟨"Indledning (hjemmel)", "A20200135029", "85 b", 0⟩, ⟨"Indledning (hjemmel)", "A20200135029", "85 c", 0⟩, ⟨"Indledning (hjemmel)", "A20200135029", "85 d", 0⟩, ⟨"Indledning (hjemmel)", "A20200135029", "92 c", 0⟩, ⟨"Indledning (hjemmel)", "A20200135029", "93", 2⟩]
def expectedExtFaults_A20200135029_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20200135029 § 44 c", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20200135029 § 85 b", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20200135029 § 85 c", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20200135029 § 85 d", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20200135029 § 92 c", "missing_para"⟩]
theorem ext_verified_A20200135029_0 : checkExtParaRefsTo DkLaw.D.A20200135029.law extRefs_A20200135029_0 = expectedExtFaults_A20200135029_0 := by decide +kernel

end DkLaw.C.B20250102605
