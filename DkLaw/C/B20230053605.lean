import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20260070029

namespace DkLaw.C.B20230053605
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 13, stk. 7", "A20210128429", "7", 0⟩, ⟨"§ 13, stk. 7", "A20210128429", "8 a", 2⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20260070029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260070029", "5", 1⟩, ⟨"§ 1, stk. 1", "A20260070029", "5", 3⟩, ⟨"§ 1, stk. 2", "A20260070029", "5 b", 2⟩, ⟨"§ 2, stk. 2", "A20260070029", "19", 0⟩, ⟨"§ 3", "A20260070029", "5", 5⟩, ⟨"§ 5, stk. 1", "A20260070029", "10", 3⟩, ⟨"§ 5, stk. 1", "A20260070029", "10", 4⟩, ⟨"§ 6", "A20260070029", "5", 9⟩, ⟨"§ 6", "A20260070029", "24", 0⟩, ⟨"§ 7, stk. 1", "A20260070029", "37", 3⟩, ⟨"§ 8", "A20260070029", "13", 2⟩, ⟨"§ 10, stk. 1", "A20260070029", "11 b", 1⟩, ⟨"§ 10, stk. 2", "A20260070029", "11 b", 2⟩, ⟨"§ 10, stk. 3", "A20260070029", "11 b", 2⟩, ⟨"§ 12, stk. 1", "A20260070029", "17", 2⟩, ⟨"§ 13, stk. 1", "A20260070029", "17", 1⟩, ⟨"§ 15", "A20260070029", "14", 1⟩, ⟨"§ 16", "A20260070029", "11", 1⟩, ⟨"§ 16", "A20260070029", "17", 1⟩, ⟨"§ 16", "A20260070029", "17", 2⟩, ⟨"§ 16", "A20260070029", "17", 3⟩, ⟨"§ 16", "A20260070029", "20", 0⟩, ⟨"§ 16", "A20260070029", "14", 0⟩, ⟨"§ 17", "A20260070029", "11", 1⟩, ⟨"§ 18, stk. 2", "A20260070029", "10", 0⟩, ⟨"§ 18, stk. 2", "A20260070029", "11", 0⟩, ⟨"§ 18, stk. 2", "A20260070029", "13", 0⟩, ⟨"§ 19", "A20260070029", "19", 0⟩, ⟨"§ 24", "A20260070029", "3", 1⟩, ⟨"§ 28, stk. 1", "A20260070029", "5 c", 1⟩, ⟨"§ 28, stk. 1", "A20260070029", "1", 0⟩, ⟨"§ 28, stk. 2", "A20260070029", "5 c", 1⟩, ⟨"Indledning (hjemmel)", "A20260070029", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20260070029", "5", 9⟩, ⟨"Indledning (hjemmel)", "A20260070029", "5 c", 2⟩, ⟨"Indledning (hjemmel)", "A20260070029", "8", 3⟩, ⟨"Indledning (hjemmel)", "A20260070029", "10", 1⟩, ⟨"Indledning (hjemmel)", "A20260070029", "11", 2⟩, ⟨"Indledning (hjemmel)", "A20260070029", "11", 3⟩, ⟨"Indledning (hjemmel)", "A20260070029", "11 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260070029", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20260070029", "15", 1⟩, ⟨"Indledning (hjemmel)", "A20260070029", "15", 3⟩, ⟨"Indledning (hjemmel)", "A20260070029", "18", 4⟩, ⟨"Indledning (hjemmel)", "A20260070029", "20", 0⟩, ⟨"Indledning (hjemmel)", "A20260070029", "24", 1⟩, ⟨"Indledning (hjemmel)", "A20260070029", "26", 3⟩, ⟨"Indledning (hjemmel)", "A20260070029", "37", 5⟩]
def expectedExtFaults_A20260070029_0 : List ParaFault := []
theorem ext_verified_A20260070029_0 : checkExtParaRefsTo DkLaw.D.A20260070029.law extRefs_A20260070029_0 = expectedExtFaults_A20260070029_0 := by decide +kernel

end DkLaw.C.B20230053605
