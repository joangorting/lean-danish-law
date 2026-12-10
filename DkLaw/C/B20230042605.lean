import DkLaw.Basic
import DkLaw.D.A20240043529
import DkLaw.D.A20240105029
import DkLaw.D.A20260011829
import DkLaw.D.B20230042505
import DkLaw.D.B20240058805

namespace DkLaw.C.B20230042605
open DkLaw

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 360, stk. 1", "A20240043529", "132", 1⟩, ⟨"§ 360, stk. 2", "A20240043529", "132", 3⟩, ⟨"§ 382, stk. 2", "A20240043529", "134", 6⟩, ⟨"§ 382, stk. 3", "A20240043529", "134", 7⟩, ⟨"Indledning (hjemmel)", "A20240043529", "129", 1⟩, ⟨"Indledning (hjemmel)", "A20240043529", "134", 3⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240105029_0 : List ExtParaRef := [⟨"§ 360, stk. 1", "A20240105029", "87", 2⟩, ⟨"§ 360, stk. 2", "A20240105029", "87", 4⟩, ⟨"Indledning (hjemmel)", "A20240105029", "27", 3⟩]
def expectedExtFaults_A20240105029_0 : List ParaFault := []
theorem ext_verified_A20240105029_0 : checkExtParaRefsTo DkLaw.D.A20240105029.law extRefs_A20240105029_0 = expectedExtFaults_A20240105029_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 63, stk. 1", "A20260011829", "26", 2⟩, ⟨"§ 74, stk. 1", "A20260011829", "18", 3⟩, ⟨"§ 92, stk. 1", "A20260011829", "23", 0⟩, ⟨"§ 104, stk. 1", "A20260011829", "29", 0⟩, ⟨"§ 118, stk. 1", "A20260011829", "18", 4⟩, ⟨"§ 118, stk. 2", "A20260011829", "18", 2⟩, ⟨"§ 122, stk. 1", "A20260011829", "29", 1⟩, ⟨"§ 123, stk. 1", "A20260011829", "29", 1⟩, ⟨"§ 145, stk. 1", "A20260011829", "92 a", 2⟩, ⟨"§ 145, stk. 1", "A20260011829", "42", 4⟩, ⟨"§ 175", "A20260011829", "29", 1⟩, ⟨"§ 194, stk. 1", "A20260011829", "26", 2⟩, ⟨"§ 194, stk. 3", "A20260011829", "26", 3⟩, ⟨"§ 194, stk. 3", "A20260011829", "26", 2⟩, ⟨"§ 201, stk. 1", "A20260011829", "29", 1⟩, ⟨"§ 203, stk. 1", "A20260011829", "29", 1⟩, ⟨"§ 203, stk. 1", "A20260011829", "29", 3⟩, ⟨"§ 203, stk. 1", "A20260011829", "29", 2⟩, ⟨"§ 278, stk. 2", "A20260011829", "28", 0⟩, ⟨"§ 278, stk. 2", "A20260011829", "29", 0⟩, ⟨"§ 355", "A20260011829", "99", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "95", 3⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

def extRefs_B20230042505_0 : List ExtParaRef := [⟨"§ 193, stk. 1", "B20230042505", "54", 0⟩]
def expectedExtFaults_B20230042505_0 : List ParaFault := []
theorem ext_verified_B20230042505_0 : checkExtParaRefsTo DkLaw.D.B20230042505.law extRefs_B20230042505_0 = expectedExtFaults_B20230042505_0 := by decide +kernel

def extRefs_B20240058805_0 : List ExtParaRef := [⟨"§ 275, stk. 1", "B20240058805", "1", 0⟩, ⟨"§ 275, stk. 1", "B20240058805", "7", 0⟩]
def expectedExtFaults_B20240058805_0 : List ParaFault := []
theorem ext_verified_B20240058805_0 : checkExtParaRefsTo DkLaw.D.B20240058805.law extRefs_B20240058805_0 = expectedExtFaults_B20240058805_0 := by decide +kernel

end DkLaw.C.B20230042605
