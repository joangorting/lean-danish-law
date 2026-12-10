import DkLaw.Basic
import DkLaw.D.A20220056430
import DkLaw.D.A20240043529

namespace DkLaw.C.B20260071605
open DkLaw

def extRefs_A20220056430_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20220056430", "2", 1⟩, ⟨"§ 1, stk. 2", "A20220056430", "6", 0⟩, ⟨"§ 2, stk. 1", "A20220056430", "6", 0⟩, ⟨"§ 6, stk. 1", "A20220056430", "2", 1⟩, ⟨"§ 9, stk. 1", "A20220056430", "7", 1⟩, ⟨"§ 18, stk. 1", "A20220056430", "10", 1⟩, ⟨"§ 18, stk. 1", "A20220056430", "10", 2⟩, ⟨"§ 22, stk. 1", "A20220056430", "10", 1⟩, ⟨"§ 31", "A20220056430", "12", 0⟩, ⟨"Indledning (hjemmel)", "A20220056430", "2", 5⟩, ⟨"Indledning (hjemmel)", "A20220056430", "3", 2⟩, ⟨"Indledning (hjemmel)", "A20220056430", "3", 3⟩, ⟨"Indledning (hjemmel)", "A20220056430", "3", 4⟩, ⟨"Indledning (hjemmel)", "A20220056430", "3", 5⟩, ⟨"Indledning (hjemmel)", "A20220056430", "5", 7⟩, ⟨"Indledning (hjemmel)", "A20220056430", "6", 3⟩, ⟨"Indledning (hjemmel)", "A20220056430", "7", 6⟩, ⟨"Indledning (hjemmel)", "A20220056430", "7", 7⟩, ⟨"Indledning (hjemmel)", "A20220056430", "8", 5⟩, ⟨"Indledning (hjemmel)", "A20220056430", "8", 6⟩, ⟨"Indledning (hjemmel)", "A20220056430", "9", 3⟩, ⟨"Indledning (hjemmel)", "A20220056430", "10", 4⟩, ⟨"Indledning (hjemmel)", "A20220056430", "10", 5⟩, ⟨"Indledning (hjemmel)", "A20220056430", "13", 4⟩, ⟨"Indledning (hjemmel)", "A20220056430", "17", 0⟩, ⟨"Indledning (hjemmel)", "A20220056430", "18", 0⟩, ⟨"Indledning (hjemmel)", "A20220056430", "20", 0⟩, ⟨"Indledning (hjemmel)", "A20220056430", "21", 2⟩, ⟨"Indledning (hjemmel)", "A20220056430", "21", 3⟩, ⟨"Indledning (hjemmel)", "A20220056430", "22", 1⟩, ⟨"Indledning (hjemmel)", "A20220056430", "22", 2⟩, ⟨"Indledning (hjemmel)", "A20220056430", "22", 3⟩, ⟨"Indledning (hjemmel)", "A20220056430", "23", 0⟩, ⟨"Indledning (hjemmel)", "A20220056430", "24", 2⟩, ⟨"Indledning (hjemmel)", "A20220056430", "25", 0⟩, ⟨"Indledning (hjemmel)", "A20220056430", "26", 2⟩, ⟨"Indledning (hjemmel)", "A20220056430", "27", 0⟩]
def expectedExtFaults_A20220056430_0 : List ParaFault := []
theorem ext_verified_A20220056430_0 : checkExtParaRefsTo DkLaw.D.A20220056430.law extRefs_A20220056430_0 = expectedExtFaults_A20220056430_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 32, stk. 1", "A20240043529", "74", 1⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

end DkLaw.C.B20260071605
