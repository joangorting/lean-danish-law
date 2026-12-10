import DkLaw.Basic
import DkLaw.D.A20250026529
import DkLaw.D.A20250150029
import DkLaw.D.A20260046529
import DkLaw.D.A20260054429
import DkLaw.D.B20230085705

namespace DkLaw.C.B20260089105
open DkLaw

def extRefs_A20250026529_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20250026529", "2", 1⟩, ⟨"§ 13, stk. 1", "A20250026529", "2", 1⟩]
def expectedExtFaults_A20250026529_0 : List ParaFault := []
theorem ext_verified_A20250026529_0 : checkExtParaRefsTo DkLaw.D.A20250026529.law extRefs_A20250026529_0 = expectedExtFaults_A20250026529_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 2", "A20250150029", "2", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20260046529", "20", 1⟩, ⟨"§ 13, stk. 1", "A20260046529", "20", 1⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 2", "A20260054429", "5", 0⟩, ⟨"§ 5, stk. 1", "A20260054429", "19", 0⟩, ⟨"§ 5, stk. 4", "A20260054429", "40", 0⟩, ⟨"§ 5, stk. 4", "A20260054429", "42", 0⟩, ⟨"§ 5, stk. 4", "A20260054429", "44", 0⟩, ⟨"§ 14", "A20260054429", "84 a", 1⟩, ⟨"§ 14", "A20260054429", "84 a", 3⟩, ⟨"§ 15", "A20260054429", "22", 1⟩, ⟨"§ 26, stk. 1", "A20260054429", "22", 1⟩, ⟨"§ 28, stk. 3", "A20260054429", "84", 4⟩, ⟨"§ 30, stk. 5", "A20260054429", "73", 2⟩, ⟨"§ 30, stk. 5", "A20260054429", "73 a", 0⟩, ⟨"§ 30, stk. 5", "A20260054429", "76", 0⟩, ⟨"§ 33, stk. 6", "A20260054429", "45 a", 2⟩, ⟨"§ 34, stk. 3", "A20260054429", "73", 2⟩, ⟨"§ 36", "A20260054429", "73", 2⟩, ⟨"§ 36", "A20260054429", "73 a", 0⟩, ⟨"§ 36", "A20260054429", "76", 0⟩, ⟨"§ 40", "A20260054429", "73", 2⟩, ⟨"§ 40", "A20260054429", "73 a", 0⟩, ⟨"§ 40", "A20260054429", "76", 0⟩, ⟨"§ 44, stk. 2", "A20260054429", "47 a", 3⟩, ⟨"§ 50, stk. 1", "A20260054429", "46", 2⟩, ⟨"§ 51, stk. 1", "A20260054429", "46", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "26", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "45", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "45 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "45 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "46", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "46", 4⟩, ⟨"Indledning (hjemmel)", "A20260054429", "47 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "47 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "47 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "47 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "68 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "78", 7⟩, ⟨"Indledning (hjemmel)", "A20260054429", "84", 9⟩, ⟨"Indledning (hjemmel)", "A20260054429", "84 a", 6⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "92 b", 1⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

def extRefs_B20230085705_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "B20230085705", "2", 0⟩, ⟨"§ 9, stk. 3", "B20230085705", "2", 0⟩]
def expectedExtFaults_B20230085705_0 : List ParaFault := []
theorem ext_verified_B20230085705_0 : checkExtParaRefsTo DkLaw.D.B20230085705.law extRefs_B20230085705_0 = expectedExtFaults_B20230085705_0 := by decide +kernel

end DkLaw.C.B20260089105
