import DkLaw.Basic
import DkLaw.D.A20230033929
import DkLaw.D.A20230070329
import DkLaw.D.A20240100829
import DkLaw.D.A20260089629

namespace DkLaw.C.B20260078305
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20230033929", "39", 1⟩, ⟨"§ 1, stk. 5", "A20230033929", "39", 3⟩, ⟨"§ 6, stk. 9", "A20230033929", "62", 0⟩, ⟨"§ 62, stk. 1", "A20230033929", "60", 1⟩, ⟨"Indledning (hjemmel)", "A20230033929", "61", 2⟩, ⟨"Indledning (hjemmel)", "A20230033929", "61", 3⟩, ⟨"Indledning (hjemmel)", "A20230033929", "62", 1⟩, ⟨"Indledning (hjemmel)", "A20230033929", "104", 3⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_A20230070329_0 : List ExtParaRef := [⟨"§ 6, stk. 11", "A20230070329", "12 a", 1⟩, ⟨"§ 6, stk. 12", "A20230070329", "12 a", 1⟩, ⟨"§ 6, stk. 13", "A20230070329", "12 a", 1⟩, ⟨"§ 6, stk. 14", "A20230070329", "12 a", 1⟩, ⟨"§ 6, stk. 15", "A20230070329", "12 a", 1⟩, ⟨"§ 11, stk. 2", "A20230070329", "8", 0⟩, ⟨"§ 46, stk. 4", "A20230070329", "12", 1⟩, ⟨"§ 46, stk. 4", "A20230070329", "12", 6⟩, ⟨"§ 46, stk. 5", "A20230070329", "12", 1⟩, ⟨"§ 46, stk. 5", "A20230070329", "12", 6⟩, ⟨"§ 50, stk. 1", "A20230070329", "12", 1⟩, ⟨"§ 50, stk. 1", "A20230070329", "12", 6⟩, ⟨"§ 62, stk. 4", "A20230070329", "11", 1⟩, ⟨"§ 63", "A20230070329", "11", 1⟩, ⟨"§ 116, stk. 1", "A20230070329", "12", 3⟩, ⟨"§ 116, stk. 2", "A20230070329", "12", 3⟩, ⟨"§ 116, stk. 3", "A20230070329", "12", 1⟩, ⟨"Indledning (hjemmel)", "A20230070329", "11 a", 2⟩, ⟨"Indledning (hjemmel)", "A20230070329", "11 b", 2⟩, ⟨"Indledning (hjemmel)", "A20230070329", "12", 6⟩, ⟨"Indledning (hjemmel)", "A20230070329", "38", 1⟩, ⟨"Indledning (hjemmel)", "A20230070329", "42", 1⟩, ⟨"Indledning (hjemmel)", "A20230070329", "42", 2⟩, ⟨"Indledning (hjemmel)", "A20230070329", "42", 3⟩, ⟨"Indledning (hjemmel)", "A20230070329", "43", 0⟩, ⟨"Indledning (hjemmel)", "A20230070329", "72", 2⟩]
def expectedExtFaults_A20230070329_0 : List ParaFault := []
theorem ext_verified_A20230070329_0 : checkExtParaRefsTo DkLaw.D.A20230070329.law extRefs_A20230070329_0 = expectedExtFaults_A20230070329_0 := by decide +kernel

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20240100829", "55", 0⟩, ⟨"§ 11, stk. 1", "A20240100829", "54", 0⟩, ⟨"§ 11, stk. 1", "A20240100829", "70 e", 0⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 5", "A20260089629", "142", 0⟩, ⟨"§ 107", "A20260089629", "74", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20260078305
