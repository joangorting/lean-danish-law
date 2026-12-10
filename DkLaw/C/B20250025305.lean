import DkLaw.Basic
import DkLaw.D.A20230033929
import DkLaw.D.A20230070329
import DkLaw.D.A20260089629
import DkLaw.D.B20190154105

namespace DkLaw.C.B20250025305
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20230033929", "66", 2⟩, ⟨"§ 1, stk. 4", "A20230033929", "7", 1⟩, ⟨"§ 1, stk. 4", "A20230033929", "39", 1⟩, ⟨"§ 1, stk. 5", "A20230033929", "39", 1⟩, ⟨"§ 1, stk. 6", "A20230033929", "60", 1⟩, ⟨"§ 1, stk. 7", "A20230033929", "71 d", 0⟩, ⟨"§ 2", "A20230033929", "72", 1⟩, ⟨"§ 3", "A20230033929", "64", 0⟩, ⟨"§ 3", "A20230033929", "7", 0⟩, ⟨"§ 3", "A20230033929", "29", 0⟩, ⟨"§ 3", "A20230033929", "30", 0⟩, ⟨"§ 5, stk. 1", "A20230033929", "60", 1⟩, ⟨"§ 5, stk. 2", "A20230033929", "34", 0⟩, ⟨"§ 10, stk. 2", "A20230033929", "66", 4⟩, ⟨"§ 14, stk. 1", "A20230033929", "34", 0⟩, ⟨"§ 14, stk. 2", "A20230033929", "58", 0⟩, ⟨"§ 17, stk. 1", "A20230033929", "68", 1⟩, ⟨"§ 17, stk. 1", "A20230033929", "68", 3⟩, ⟨"§ 32, stk. 1", "A20230033929", "39", 1⟩, ⟨"§ 35", "A20230033929", "39", 1⟩, ⟨"§ 35", "A20230033929", "60", 2⟩, ⟨"§ 40", "A20230033929", "71 b", 5⟩, ⟨"§ 41", "A20230033929", "71 b", 5⟩, ⟨"Indledning (hjemmel)", "A20230033929", "43 b", 3⟩, ⟨"Indledning (hjemmel)", "A20230033929", "43 c", 3⟩, ⟨"Indledning (hjemmel)", "A20230033929", "68", 1⟩, ⟨"Indledning (hjemmel)", "A20230033929", "70", 1⟩, ⟨"Indledning (hjemmel)", "A20230033929", "71 b", 3⟩, ⟨"Indledning (hjemmel)", "A20230033929", "71 b", 5⟩, ⟨"Indledning (hjemmel)", "A20230033929", "71 d", 2⟩, ⟨"Indledning (hjemmel)", "A20230033929", "104", 3⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_A20230070329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230070329", "3 b", 1⟩, ⟨"Indledning (hjemmel)", "A20230070329", "72", 2⟩]
def expectedExtFaults_A20230070329_0 : List ParaFault := []
theorem ext_verified_A20230070329_0 : checkExtParaRefsTo DkLaw.D.A20230070329.law extRefs_A20230070329_0 = expectedExtFaults_A20230070329_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 24, stk. 3", "A20260089629", "202 a", 0⟩, ⟨"§ 28", "A20260089629", "202 b", 0⟩, ⟨"§ 28", "A20260089629", "202 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "202 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "202 b", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "202 c", 2⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

def extRefs_B20190154105_0 : List ExtParaRef := [⟨"§ 33, stk. 5", "B20190154105", "40", 0⟩]
def expectedExtFaults_B20190154105_0 : List ParaFault := []
theorem ext_verified_B20190154105_0 : checkExtParaRefsTo DkLaw.D.B20190154105.law extRefs_B20190154105_0 = expectedExtFaults_B20190154105_0 := by decide +kernel

end DkLaw.C.B20250025305
