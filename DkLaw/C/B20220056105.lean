import DkLaw.Basic
import DkLaw.D.A20200011629
import DkLaw.D.A20210079429
import DkLaw.D.A20240092729
import DkLaw.D.B20140142605

namespace DkLaw.C.B20220056105
open DkLaw

def extRefs_A20200011629_0 : List ExtParaRef := [⟨"§ 2", "A20200011629", "12", 0⟩, ⟨"§ 2", "A20200011629", "14", 0⟩, ⟨"§ 2", "A20200011629", "15", 0⟩, ⟨"§ 2", "A20200011629", "20", 0⟩, ⟨"§ 2", "A20200011629", "24", 0⟩, ⟨"§ 2", "A20200011629", "8", 1⟩, ⟨"§ 2", "A20200011629", "8", 2⟩, ⟨"§ 2", "A20200011629", "20", 1⟩, ⟨"§ 2", "A20200011629", "16", 2⟩, ⟨"§ 3, stk. 1", "A20200011629", "12", 0⟩, ⟨"§ 3, stk. 1", "A20200011629", "16", 0⟩, ⟨"§ 4, stk. 1", "A20200011629", "20", 0⟩, ⟨"§ 5, stk. 1", "A20200011629", "8", 2⟩, ⟨"§ 5, stk. 2", "A20200011629", "12", 0⟩, ⟨"§ 5, stk. 2", "A20200011629", "16", 0⟩, ⟨"§ 6, stk. 1", "A20200011629", "20", 1⟩, ⟨"§ 6, stk. 2", "A20200011629", "20", 0⟩, ⟨"§ 7, stk. 1", "A20200011629", "20", 0⟩, ⟨"§ 8, stk. 2", "A20200011629", "8", 1⟩, ⟨"§ 8, stk. 2", "A20200011629", "20", 1⟩, ⟨"§ 8, stk. 4", "A20200011629", "12", 0⟩, ⟨"§ 8, stk. 4", "A20200011629", "14", 0⟩, ⟨"§ 8, stk. 4", "A20200011629", "15", 0⟩, ⟨"§ 9, stk. 1", "A20200011629", "12", 0⟩, ⟨"§ 9, stk. 1", "A20200011629", "14", 0⟩, ⟨"§ 9, stk. 1", "A20200011629", "15", 0⟩, ⟨"§ 9, stk. 1", "A20200011629", "20", 0⟩, ⟨"§ 9, stk. 2", "A20200011629", "14", 0⟩, ⟨"§ 10, stk. 1", "A20200011629", "30", 2⟩, ⟨"§ 10, stk. 1", "A20200011629", "30", 3⟩, ⟨"§ 10, stk. 2", "A20200011629", "29", 0⟩, ⟨"§ 11, stk. 1", "A20200011629", "8", 0⟩, ⟨"§ 12", "A20200011629", "20", 0⟩, ⟨"§ 14, stk. 1", "A20200011629", "9", 1⟩, ⟨"§ 15", "A20200011629", "24", 0⟩, ⟨"§ 15", "A20200011629", "24", 4⟩, ⟨"§ 16, stk. 1", "A20200011629", "24", 0⟩, ⟨"§ 16, stk. 6", "A20200011629", "24", 3⟩, ⟨"§ 16, stk. 6", "A20200011629", "24", 4⟩, ⟨"§ 17, stk. 1", "A20200011629", "24", 1⟩, ⟨"§ 17, stk. 1", "A20200011629", "24", 2⟩, ⟨"§ 17, stk. 3", "A20200011629", "24", 3⟩, ⟨"§ 17, stk. 4", "A20200011629", "24", 1⟩, ⟨"§ 17, stk. 4", "A20200011629", "24", 2⟩, ⟨"§ 18, stk. 1", "A20200011629", "24", 1⟩, ⟨"§ 18, stk. 1", "A20200011629", "24", 2⟩, ⟨"§ 18, stk. 3", "A20200011629", "24", 1⟩, ⟨"§ 22", "A20200011629", "38 a", 0⟩, ⟨"Indledning (hjemmel)", "A20200011629", "8", 3⟩, ⟨"Indledning (hjemmel)", "A20200011629", "9", 2⟩, ⟨"Indledning (hjemmel)", "A20200011629", "20", 3⟩, ⟨"Indledning (hjemmel)", "A20200011629", "24", 6⟩, ⟨"Indledning (hjemmel)", "A20200011629", "24", 7⟩, ⟨"Indledning (hjemmel)", "A20200011629", "37", 1⟩, ⟨"Indledning (hjemmel)", "A20200011629", "37 a", 1⟩, ⟨"Indledning (hjemmel)", "A20200011629", "37 a", 2⟩, ⟨"Indledning (hjemmel)", "A20200011629", "37 b", 2⟩, ⟨"Indledning (hjemmel)", "A20200011629", "50", 3⟩]
def expectedExtFaults_A20200011629_0 : List ParaFault := []
theorem ext_verified_A20200011629_0 : checkExtParaRefsTo DkLaw.D.A20200011629.law extRefs_A20200011629_0 = expectedExtFaults_A20200011629_0 := by decide +kernel

def extRefs_A20210079429_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "A20210079429", "75", 3⟩, ⟨"§ 14, stk. 1", "A20210079429", "75", 4⟩, ⟨"§ 14, stk. 1", "A20210079429", "75", 5⟩]
def expectedExtFaults_A20210079429_0 : List ParaFault := []
theorem ext_verified_A20210079429_0 : checkExtParaRefsTo DkLaw.D.A20210079429.law extRefs_A20210079429_0 = expectedExtFaults_A20210079429_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 18, stk. 2", "A20240092729", "22", 0⟩, ⟨"§ 18, stk. 2", "A20240092729", "29", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_B20140142605_0 : List ExtParaRef := [⟨"§ 20", "B20140142605", "7", 0⟩]
def expectedExtFaults_B20140142605_0 : List ParaFault := []
theorem ext_verified_B20140142605_0 : checkExtParaRefsTo DkLaw.D.B20140142605.law extRefs_B20140142605_0 = expectedExtFaults_B20140142605_0 := by decide +kernel

end DkLaw.C.B20220056105
