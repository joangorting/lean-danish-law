import DkLaw.Basic
import DkLaw.D.A20230033929
import DkLaw.D.A20230070329
import DkLaw.D.A20240100829

namespace DkLaw.C.B20240081605
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20230033929", "60", 2⟩, ⟨"Indledning (hjemmel)", "A20230033929", "60", 2⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_A20230070329_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20230070329", "11", 1⟩, ⟨"§ 1, stk. 3", "A20230070329", "12", 1⟩, ⟨"§ 1, stk. 6", "A20230070329", "11 a", 1⟩, ⟨"§ 1, stk. 7", "A20230070329", "11 b", 1⟩, ⟨"§ 4, stk. 1", "A20230070329", "31", 3⟩, ⟨"§ 4, stk. 2", "A20230070329", "15", 5⟩, ⟨"§ 5, stk. 2", "A20230070329", "23", 1⟩, ⟨"§ 5, stk. 4", "A20230070329", "15", 5⟩, ⟨"§ 6, stk. 3", "A20230070329", "12", 1⟩, ⟨"§ 6, stk. 3", "A20230070329", "12 c", 0⟩, ⟨"§ 6, stk. 3", "A20230070329", "12", 6⟩, ⟨"§ 6, stk. 5", "A20230070329", "11 a", 1⟩, ⟨"§ 6, stk. 6", "A20230070329", "11 b", 1⟩, ⟨"§ 7, stk. 5", "A20230070329", "12", 1⟩, ⟨"§ 7, stk. 6", "A20230070329", "11 a", 1⟩, ⟨"§ 7, stk. 7", "A20230070329", "11 b", 1⟩, ⟨"§ 13, stk. 1", "A20230070329", "11 a", 1⟩, ⟨"§ 13, stk. 1", "A20230070329", "11 b", 1⟩, ⟨"§ 15, stk. 2", "A20230070329", "11 a", 1⟩, ⟨"§ 15, stk. 2", "A20230070329", "11 b", 1⟩, ⟨"§ 20, stk. 5", "A20230070329", "11", 0⟩, ⟨"§ 20, stk. 5", "A20230070329", "12", 0⟩, ⟨"§ 24, stk. 1", "A20230070329", "11", 1⟩, ⟨"§ 29", "A20230070329", "12", 1⟩, ⟨"§ 34, stk. 1", "A20230070329", "61 a", 2⟩, ⟨"§ 36, stk. 1", "A20230070329", "61 e", 2⟩, ⟨"Indledning (hjemmel)", "A20230070329", "6", 4⟩, ⟨"Indledning (hjemmel)", "A20230070329", "11", 1⟩, ⟨"Indledning (hjemmel)", "A20230070329", "11 a", 2⟩, ⟨"Indledning (hjemmel)", "A20230070329", "11 b", 2⟩, ⟨"Indledning (hjemmel)", "A20230070329", "12", 4⟩, ⟨"Indledning (hjemmel)", "A20230070329", "12", 6⟩, ⟨"Indledning (hjemmel)", "A20230070329", "33", 1⟩, ⟨"Indledning (hjemmel)", "A20230070329", "38", 0⟩, ⟨"Indledning (hjemmel)", "A20230070329", "41 a", 2⟩, ⟨"Indledning (hjemmel)", "A20230070329", "43", 0⟩, ⟨"Indledning (hjemmel)", "A20230070329", "72", 2⟩]
def expectedExtFaults_A20230070329_0 : List ParaFault := []
theorem ext_verified_A20230070329_0 : checkExtParaRefsTo DkLaw.D.A20230070329.law extRefs_A20230070329_0 = expectedExtFaults_A20230070329_0 := by decide +kernel

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 11, stk. 5", "A20240100829", "70 e", 0⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

end DkLaw.C.B20240081605
