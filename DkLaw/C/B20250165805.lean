import DkLaw.Basic
import DkLaw.D.A20230033929
import DkLaw.D.A20230070329
import DkLaw.D.A20240100829
import DkLaw.D.A20260089629

namespace DkLaw.C.B20250165805
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20230033929", "77", 0⟩, ⟨"§ 2, stk. 3", "A20230033929", "77", 0⟩, ⟨"§ 2, stk. 6", "A20230033929", "77", 0⟩, ⟨"§ 4, stk. 1", "A20230033929", "77", 0⟩, ⟨"§ 4, stk. 2", "A20230033929", "77", 0⟩, ⟨"§ 4, stk. 3", "A20230033929", "77", 0⟩, ⟨"§ 5, stk. 1", "A20230033929", "60", 2⟩, ⟨"§ 5, stk. 1", "A20230033929", "39", 0⟩, ⟨"§ 7, stk. 1", "A20230033929", "60", 3⟩, ⟨"§ 7, stk. 1", "A20230033929", "39", 0⟩, ⟨"§ 9", "A20230033929", "77", 0⟩, ⟨"§ 13, stk. 1", "A20230033929", "77", 0⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_A20230070329_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20230070329", "56", 4⟩, ⟨"§ 12, stk. 4", "A20230070329", "12", 2⟩, ⟨"§ 13, stk. 1", "A20230070329", "12", 1⟩, ⟨"Indledning (hjemmel)", "A20230070329", "44", 1⟩, ⟨"Indledning (hjemmel)", "A20230070329", "44", 2⟩, ⟨"Indledning (hjemmel)", "A20230070329", "44", 3⟩, ⟨"Indledning (hjemmel)", "A20230070329", "44", 6⟩, ⟨"Indledning (hjemmel)", "A20230070329", "72", 2⟩]
def expectedExtFaults_A20230070329_0 : List ParaFault := []
theorem ext_verified_A20230070329_0 : checkExtParaRefsTo DkLaw.D.A20230070329.law extRefs_A20230070329_0 = expectedExtFaults_A20230070329_0 := by decide +kernel

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20240100829", "70 e", 4⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20260089629", "143", 0⟩, ⟨"§ 6, stk. 1", "A20260089629", "154", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20250165805
