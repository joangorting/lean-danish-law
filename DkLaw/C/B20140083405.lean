import DkLaw.Basic
import DkLaw.D.A20240100829
import DkLaw.D.A20260089629

namespace DkLaw.C.B20140083405
open DkLaw

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 19", "A20240100829", "7", 2⟩, ⟨"§ 19", "A20240100829", "8", 2⟩, ⟨"§ 19", "A20240100829", "8", 1⟩, ⟨"Indledning (hjemmel)", "A20240100829", "18", 0⟩, ⟨"Indledning (hjemmel)", "A20240100829", "21", 0⟩, ⟨"Indledning (hjemmel)", "A20240100829", "22", 3⟩, ⟨"Indledning (hjemmel)", "A20240100829", "71", 2⟩, ⟨"Indledning (hjemmel)", "A20240100829", "71", 3⟩, ⟨"Indledning (hjemmel)", "A20240100829", "71", 4⟩, ⟨"Indledning (hjemmel)", "A20240100829", "71", 6⟩, ⟨"Indledning (hjemmel)", "A20240100829", "72", 0⟩, ⟨"Indledning (hjemmel)", "A20240100829", "91", 0⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := [⟨"§ 19", "A20240100829 § 7, stk. 2", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20240100829 § 71, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 19", "A20260089629", "215", 2⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := [⟨"§ 19", "A20260089629 § 215", "repealed_para"⟩]
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20140083405
