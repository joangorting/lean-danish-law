import DkLaw.Basic
import DkLaw.D.A20250077430
import DkLaw.D.B20260100705

namespace DkLaw.C.B20250165305
open DkLaw

def extRefs_A20250077430_0 : List ExtParaRef := [⟨"§ 1", "A20250077430", "13", 1⟩, ⟨"§ 3, stk. 1", "A20250077430", "13", 1⟩, ⟨"§ 4", "A20250077430", "13", 2⟩, ⟨"§ 4", "A20250077430", "13", 3⟩, ⟨"§ 5", "A20250077430", "13", 2⟩, ⟨"§ 10", "A20250077430", "13", 2⟩, ⟨"§ 12, stk. 2", "A20250077430", "12", 1⟩, ⟨"§ 12, stk. 2", "A20250077430", "7", 0⟩, ⟨"§ 12, stk. 2", "A20250077430", "8", 0⟩, ⟨"§ 17, stk. 2", "A20250077430", "13", 2⟩, ⟨"§ 17, stk. 2", "A20250077430", "13", 3⟩, ⟨"§ 18", "A20250077430", "13", 2⟩, ⟨"§ 18", "A20250077430", "13", 3⟩, ⟨"§ 20", "A20250077430", "13", 3⟩, ⟨"§ 23", "A20250077430", "13", 2⟩, ⟨"§ 23", "A20250077430", "13", 3⟩, ⟨"§ 24, stk. 2", "A20250077430", "13", 2⟩, ⟨"§ 29", "A20250077430", "18", 0⟩, ⟨"§ 31", "A20250077430", "13", 2⟩, ⟨"§ 35, stk. 2", "A20250077430", "14", 2⟩, ⟨"§ 61, stk. 2", "A20250077430", "13", 3⟩, ⟨"§ 61, stk. 3", "A20250077430", "13", 2⟩, ⟨"§ 64, stk. 1", "A20250077430", "23", 0⟩, ⟨"§ 67, stk. 1", "A20250077430", "20", 0⟩, ⟨"§ 67, stk. 2", "A20250077430", "20", 0⟩, ⟨"§ 68, stk. 2", "A20250077430", "14", 2⟩, ⟨"§ 69, stk. 1", "A20250077430", "19", 0⟩, ⟨"§ 73", "A20250077430", "35", 1⟩, ⟨"Indledning (hjemmel)", "A20250077430", "13", 4⟩, ⟨"Indledning (hjemmel)", "A20250077430", "13", 5⟩, ⟨"Indledning (hjemmel)", "A20250077430", "13", 6⟩, ⟨"Indledning (hjemmel)", "A20250077430", "13", 7⟩, ⟨"Indledning (hjemmel)", "A20250077430", "15", 1⟩, ⟨"Indledning (hjemmel)", "A20250077430", "17", 0⟩, ⟨"Indledning (hjemmel)", "A20250077430", "22", 3⟩, ⟨"Indledning (hjemmel)", "A20250077430", "28", 1⟩, ⟨"Indledning (hjemmel)", "A20250077430", "28", 2⟩, ⟨"Indledning (hjemmel)", "A20250077430", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20250077430", "31", 0⟩, ⟨"Indledning (hjemmel)", "A20250077430", "32", 1⟩, ⟨"Indledning (hjemmel)", "A20250077430", "33", 1⟩, ⟨"Indledning (hjemmel)", "A20250077430", "36", 4⟩]
def expectedExtFaults_A20250077430_0 : List ParaFault := []
theorem ext_verified_A20250077430_0 : checkExtParaRefsTo DkLaw.D.A20250077430.law extRefs_A20250077430_0 = expectedExtFaults_A20250077430_0 := by decide +kernel

def extRefs_B20260100705_0 : List ExtParaRef := [⟨"§ 2", "B20260100705", "53", 1⟩]
def expectedExtFaults_B20260100705_0 : List ParaFault := []
theorem ext_verified_B20260100705_0 : checkExtParaRefsTo DkLaw.D.B20260100705.law extRefs_B20260100705_0 = expectedExtFaults_B20260100705_0 := by decide +kernel

end DkLaw.C.B20250165305
