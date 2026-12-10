import DkLaw.Basic
import DkLaw.D.A20220095829
import DkLaw.D.A20260064129

namespace DkLaw.C.B20230171005
open DkLaw

def extRefs_A20220095829_0 : List ExtParaRef := [⟨"§ 2", "A20220095829", "3", 0⟩, ⟨"§ 2", "A20220095829", "17", 0⟩, ⟨"§ 2", "A20220095829", "17", 1⟩, ⟨"§ 3", "A20220095829", "3", 0⟩, ⟨"§ 4, stk. 1", "A20220095829", "3", 0⟩, ⟨"§ 5, stk. 1", "A20220095829", "4", 3⟩, ⟨"§ 5, stk. 1", "A20220095829", "3", 0⟩, ⟨"§ 6, stk. 2", "A20220095829", "4", 5⟩, ⟨"§ 7", "A20220095829", "4", 2⟩, ⟨"§ 8", "A20220095829", "14", 1⟩, ⟨"§ 10, stk. 1", "A20220095829", "17", 1⟩, ⟨"§ 10, stk. 2", "A20220095829", "17", 1⟩, ⟨"§ 11", "A20220095829", "17", 1⟩, ⟨"§ 12, stk. 1", "A20220095829", "17", 1⟩, ⟨"§ 13, stk. 1", "A20220095829", "18", 3⟩, ⟨"§ 13, stk. 2", "A20220095829", "18", 5⟩, ⟨"§ 13, stk. 3", "A20220095829", "18", 5⟩, ⟨"§ 14, stk. 2", "A20220095829", "18", 6⟩, ⟨"§ 15, stk. 1", "A20220095829", "18", 2⟩, ⟨"§ 16", "A20220095829", "17", 0⟩, ⟨"§ 25, stk. 3", "A20220095829", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20220095829", "1", 4⟩, ⟨"Indledning (hjemmel)", "A20220095829", "1", 5⟩, ⟨"Indledning (hjemmel)", "A20220095829", "1", 6⟩, ⟨"Indledning (hjemmel)", "A20220095829", "4", 6⟩, ⟨"Indledning (hjemmel)", "A20220095829", "14", 3⟩, ⟨"Indledning (hjemmel)", "A20220095829", "17", 2⟩, ⟨"Indledning (hjemmel)", "A20220095829", "17", 3⟩, ⟨"Indledning (hjemmel)", "A20220095829", "18", 7⟩, ⟨"Indledning (hjemmel)", "A20220095829", "20", 5⟩, ⟨"Indledning (hjemmel)", "A20220095829", "23", 5⟩, ⟨"Indledning (hjemmel)", "A20220095829", "31", 2⟩, ⟨"Indledning (hjemmel)", "A20220095829", "48", 4⟩]
def expectedExtFaults_A20220095829_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20220095829 § 17, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20220095829_0 : checkExtParaRefsTo DkLaw.D.A20220095829.law extRefs_A20220095829_0 = expectedExtFaults_A20220095829_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20260064129", "108", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20230171005
