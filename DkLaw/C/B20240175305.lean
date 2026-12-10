import DkLaw.Basic
import DkLaw.D.A20230107429
import DkLaw.D.A20250129829
import DkLaw.D.A20260066929

namespace DkLaw.C.B20240175305
open DkLaw

def extRefs_A20230107429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230107429", "16", 0⟩, ⟨"§ 1, stk. 3", "A20230107429", "18", 0⟩, ⟨"§ 2, stk. 1", "A20230107429", "16", 0⟩, ⟨"§ 2, stk. 1", "A20230107429", "16 a", 1⟩, ⟨"§ 2, stk. 1", "A20230107429", "16 a", 3⟩, ⟨"§ 2, stk. 1", "A20230107429", "16 a", 4⟩, ⟨"§ 4, stk. 1", "A20230107429", "2", 0⟩, ⟨"§ 4, stk. 3", "A20230107429", "4", 1⟩, ⟨"§ 6", "A20230107429", "22", 1⟩, ⟨"§ 7", "A20230107429", "22", 3⟩, ⟨"§ 8, stk. 1", "A20230107429", "22", 2⟩, ⟨"§ 9, stk. 1", "A20230107429", "4", 1⟩, ⟨"§ 9, stk. 1", "A20230107429", "5", 1⟩, ⟨"§ 9, stk. 1", "A20230107429", "5", 2⟩, ⟨"§ 9, stk. 1", "A20230107429", "11", 1⟩, ⟨"§ 10", "A20230107429", "4", 1⟩, ⟨"§ 11", "A20230107429", "4", 1⟩, ⟨"§ 12", "A20230107429", "13", 0⟩, ⟨"§ 15, stk. 1", "A20230107429", "16", 2⟩, ⟨"§ 15, stk. 1", "A20230107429", "16", 3⟩, ⟨"§ 15, stk. 1", "A20230107429", "16", 4⟩, ⟨"§ 15, stk. 2", "A20230107429", "16", 3⟩, ⟨"§ 17, stk. 1", "A20230107429", "14", 3⟩, ⟨"§ 17, stk. 3", "A20230107429", "14", 3⟩, ⟨"§ 18, stk. 1", "A20230107429", "7", 1⟩, ⟨"§ 19", "A20230107429", "20 a", 2⟩, ⟨"§ 19", "A20230107429", "23", 0⟩, ⟨"§ 21, stk. 1", "A20230107429", "16 a", 2⟩, ⟨"§ 21, stk. 1", "A20230107429", "16 a", 3⟩, ⟨"§ 21, stk. 1", "A20230107429", "16 a", 4⟩, ⟨"§ 22, stk. 1", "A20230107429", "25 a", 0⟩, ⟨"§ 22, stk. 1", "A20230107429", "16", 0⟩, ⟨"§ 22, stk. 1", "A20230107429", "19", 0⟩, ⟨"Indledning (hjemmel)", "A20230107429", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20230107429", "4", 5⟩, ⟨"Indledning (hjemmel)", "A20230107429", "5", 3⟩, ⟨"Indledning (hjemmel)", "A20230107429", "7", 3⟩, ⟨"Indledning (hjemmel)", "A20230107429", "8", 4⟩, ⟨"Indledning (hjemmel)", "A20230107429", "11", 3⟩, ⟨"Indledning (hjemmel)", "A20230107429", "16", 5⟩, ⟨"Indledning (hjemmel)", "A20230107429", "20", 0⟩, ⟨"Indledning (hjemmel)", "A20230107429", "21", 2⟩, ⟨"Indledning (hjemmel)", "A20230107429", "25 a", 0⟩, ⟨"Indledning (hjemmel)", "A20230107429", "30", 4⟩]
def expectedExtFaults_A20230107429_0 : List ParaFault := []
theorem ext_verified_A20230107429_0 : checkExtParaRefsTo DkLaw.D.A20230107429.law extRefs_A20230107429_0 = expectedExtFaults_A20230107429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 20, stk. 2", "A20250129829", "480", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260066929_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20260066929", "1", 1⟩, ⟨"§ 1, stk. 4", "A20260066929", "15 b", 1⟩]
def expectedExtFaults_A20260066929_0 : List ParaFault := []
theorem ext_verified_A20260066929_0 : checkExtParaRefsTo DkLaw.D.A20260066929.law extRefs_A20260066929_0 = expectedExtFaults_A20260066929_0 := by decide +kernel

end DkLaw.C.B20240175305
